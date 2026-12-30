"""Finite falsification tests for the segment bounds, using only Python 3.9+.

No part of the proof calls this program. Run from the repository root with
python3 code/check.py. Tests raise exceptions even under python3 -O.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, combinations_with_replacement
from math import gcd


def require(condition, *details):
    if not condition:
        raise AssertionError(details)


def rank_of_relations(a):
    """Exact rational rank of all unordered pair-sum differences, repeats allowed."""
    n = len(a)
    first = {}
    basis = {}
    for i, j in combinations_with_replacement(range(n), 2):
        value = a[i] + a[j]
        if value not in first:
            first[value] = i, j
            continue
        h, l = first[value]
        v = [0] * n
        v[i] += 1
        v[j] += 1
        v[h] -= 1
        v[l] -= 1
        for p in range(n):
            if not v[p]:
                continue
            if p not in basis:
                d = gcd(*v)
                basis[p] = [x // d for x in v]
                break
            u = basis[p]
            v = [u[p] * x - v[p] * y for x, y in zip(v, u)]
    return len(basis)


def dim_one(a):
    return len(a) >= 2 and rank_of_relations(a) == len(a) - 2


def runs(a):
    groups = []
    for x in a:
        if not groups or groups[-1][-1] + 1 != x:
            groups.append([])
        groups[-1].append(x)
    return groups


def strengthened_bound(blocks):
    widths = [p[-1] - p[0] for p in blocks]
    return (2 ** (len(blocks) - 1) - 1) * sum(widths) + max(widths)


def partitions(a):
    """All unordered partitions in order of the first point of each block."""
    if not a:
        yield ()
        return
    for prev in partitions(a[:-1]):
        yield prev + ((a[-1],),)
        for i in range(len(prev)):
            yield prev[:i] + (prev[i] + (a[-1],),) + prev[i + 1:]


@lru_cache(None)
def skeletons(s):
    """Independent generation by successive integral midpoint insertions."""
    current = {(0, 2 ** (s - 1))}
    for _ in range(s - 1):
        following = set()
        for a in current:
            for x, y in combinations(a, 2):
                z, rem = divmod(x + y, 2)
                if not rem and z not in a:
                    following.add(tuple(sorted(a + (z,))))
        current = following
    return current


@lru_cache(None)
def predicted(s, length):
    """Fill one marked interval, enforcing separation from all other runs."""
    result = set()
    for a in skeletons(s):
        pairs = list(zip(a, a[1:]))
        for i, (x, y) in enumerate(pairs):
            if y - x != 1:
                continue
            if any((v - u) * length < 2 for j, (u, v) in enumerate(pairs) if j != i):
                continue
            points = {z * length for z in a}
            points.update(range(x * length, y * length + 1))
            result.add(tuple(sorted(points)))
    return result


def subsets(limit):
    for size in range(1, limit + 1):
        for tail in combinations(range(1, limit + 1), size):
            yield (0,) + tail


def compare(observed, expected, *label):
    missing = expected - observed
    extra = observed - expected
    require(not missing and not extra, label, "missing", sorted(missing)[:3],
            "extra", sorted(extra)[:3])


def box(limit):
    counts = Counter()
    equal = set()
    for a in subsets(limit):
        counts["sets"] += 1
        if not dim_one(a):
            continue
        counts["dimension_one"] += 1
        blocks = runs(a)
        s = len(blocks)
        length = len(a) - s
        if not length:
            continue
        counts["eligible"] += 1
        d = 2 ** (s - 1) * length
        require(a[-1] <= strengthened_bound(blocks) <= d, a, blocks)
        if a[-1] == d:
            equal.add(a)
    expected = set()
    for s in range(1, limit.bit_length() + 1):
        for length in range(1, limit // (2 ** (s - 1)) + 1):
            expected.update(predicted(s, length))
    compare(equal, expected, "box", limit)
    require(counts["sets"] == 2 ** limit - 1, counts)
    print("box", limit, dict(counts), "equality", len(equal), flush=True)


def arbitrary_blocks(limit):
    counts = Counter()
    for a in subsets(limit):
        if not dim_one(a):
            continue
        counts["dimension_one"] += 1
        for blocks in partitions(a):
            if len(blocks) == len(a):
                continue
            counts["partitions"] += 1
            upper = strengthened_bound(blocks)
            require(a[-1] <= upper, a, blocks, upper)
            if upper == a[-1]:
                counts["tight"] += 1
    print("all partitions in box", limit, dict(counts), flush=True)


def compositions(total, parts, low):
    if parts == 1:
        if total >= low:
            yield (total,)
        return
    for x in range(low, total - low * (parts - 1) + 1):
        for tail in compositions(total - x, parts - 1, low):
            yield (x,) + tail


def boundary(s, length):
    """All arrangements at the conjectured diameter, for fixed s and k-s."""
    d = 2 ** (s - 1) * length
    seen = 0
    equal = set()
    for widths in compositions(length, s, 0):
        for gaps in compositions(d - length, s - 1, 2):
            points = []
            start = 0
            for w, g in zip(widths, gaps + (0,)):
                points.extend(range(start, start + w + 1))
                start += w + g
            a = tuple(points)
            require(a[-1] == d and len(a) == s + length and len(runs(a)) == s, a)
            seen += 1
            if dim_one(a):
                equal.add(a)
    compare(equal, predicted(s, length), s, length)
    print("boundary", s, length, "diameter", d, "tested", seen, "equality", len(equal),
          flush=True)


if __name__ == "__main__":
    require(dim_one((0, 1)) and dim_one((0, 1, 2)) and not dim_one((0, 1, 3)),
            "rank convention")
    require((0, 2, 4, 5, 8) in predicted(4, 1), "single unit gap")
    box(16)
    arbitrary_blocks(8)
    for params in [(2, 4), (3, 3), (4, 1), (4, 2), (4, 3), (5, 1), (5, 2), (6, 1)]:
        boundary(*params)
    print("All finite checks passed.")
