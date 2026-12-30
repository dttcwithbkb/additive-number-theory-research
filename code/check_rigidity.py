"""Check Lemma 6 on up to six labels independently of the tree argument.

Normalize the last edge to 0 -> 1. Ignore orientation and ordering of
the other rows. Odd entries are required in each of those rows.
"""
from itertools import combinations, combinations_with_replacement, permutations
from math import comb


def rows(v):
    out = set()
    pairs = list(combinations_with_replacement(range(v), 2))
    for (i, j), (a, b) in combinations(pairs, 2):
        t = [0] * v
        t[i] += 1
        t[j] += 1
        t[a] -= 1
        t[b] -= 1
        if any(x % 2 for x in t):
            out.add(max(tuple(t), tuple(-x for x in t)))
    return sorted(out)


def two_minors(a, b):
    return tuple(a[i] * b[j] - a[j] * b[i]
                 for i, j in combinations(range(len(a)), 2))


def top_minors(r):
    """Yield row indices and exact determinant after deleting vertices 0,1."""
    n = len(r[0]) - 2
    t = [a[2:] for a in r]
    if n == 1:
        for i, a in enumerate(t):
            yield (i,), a[0]
        return
    pairs = {(i, j): two_minors(t[i], t[j])
             for i, j in combinations(range(len(r)), 2)}
    if n == 2:
        for ij, minors in pairs.items():
            yield ij, minors[0]
    elif n == 3:
        for i, j, k in combinations(range(len(r)), 3):
            a, b, c = pairs[i, j]
            x, y, z = t[k]
            yield (i, j, k), a*z - b*y + c*x
    elif n == 4:
        for i, j, k, l in combinations(range(len(r)), 4):
            a, b, c, d, e, f = pairs[i, j]
            g, h, u, x, y, z = pairs[k, l]
            yield (i, j, k, l), a*z - b*y + c*x + d*u - e*h + f*g
    else:
        raise ValueError("implemented for n from 1 through 4")


def midpoint_order_exists(rs):
    """Try all row orders against the statement, with no tree contractions."""
    equations = []
    for a in rs:
        if -2 in a:
            a = tuple(-x for x in a)
        if a.count(2) != 1 or a.count(-1) != 2:
            return False
        equations.append((a.index(2), {j for j, x in enumerate(a) if x == -1}))
    for order in permutations(equations):
        known = {0, 1}
        for center, ends in order:
            if center in known or not ends <= known:
                break
            known.add(center)
        else:
            return True
    return False


def check(n):
    r = rows(n + 2)
    count = full = 0
    for indices, det in top_minors(r):
        count += 1
        if abs(det) > 2**n:
            raise AssertionError((n, indices, det))
        if abs(det) == 2**n:
            full += 1
            rs = tuple(r[i] for i in indices)
            if not midpoint_order_exists(rs):
                raise AssertionError((rs, det))
    if count != comb(len(r), n) or full == 0:
        raise AssertionError((n, len(r), count, full))
    print("n", n, "row types", len(r), "matrices", count, "saturated", full, flush=True)


if __name__ == "__main__":
    for n in range(1, 5):
        check(n)
    print("All finite rigidity checks passed.")
