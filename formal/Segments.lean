import Mathlib.Combinatorics.Additive.FreimanHom
import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.Int.Interval
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith

/-!
Statements and initial reductions for the segment conjecture.
The conjecture is a proposition defined below. Its determinant estimate
and the extremal classification have not been formalized here.
-/

namespace SegmentVolume

/-- At least two points, with every isomorphic image in dimension at least two
contained in a proper affine hyperplane. -/
def DimOne (A : Finset ℤ) : Prop :=
  2 ≤ A.card ∧
    ∀ (d : ℕ), 2 ≤ d → ∀ (g : ℤ → Fin d → ℤ),
      IsAddFreimanIso 2 (A : Set ℤ) (g '' (A : Set ℤ)) g →
        ∃ (u : Fin d → ℝ) (b : ℝ), (∃ i, u i ≠ 0) ∧
          ∀ a ∈ A, (∑ i, u i * (g a i : ℝ)) = b

/-- Ordered, separated, nonempty consecutive segments covering exactly A. -/
structure Segments (A : Finset ℤ) (s : ℕ) where
  lo : Fin s → ℤ
  hi : Fin s → ℤ
  nonempty : ∀ i, lo i ≤ hi i
  separated : ∀ i j, i < j → hi i + 1 < lo j
  cover : A = Finset.univ.biUnion fun i => Finset.Icc (lo i) (hi i)

/-- An isomorphic integer image whose closed interval has at most N points.
On nonempty finite A this is the upper-bound formulation of volume. -/
def VolumeLE (A : Finset ℤ) (N : ℤ) : Prop :=
  ∃ f : ℤ → ℤ, IsAddFreimanIso 2 (A : Set ℤ) (f '' (A : Set ℤ)) f ∧
    ∀ a ∈ A, ∀ b ∈ A, f a - f b + 1 ≤ N

def ConjectureTwo : Prop :=
  ∀ (A : Finset ℤ) (s : ℕ), DimOne A → s < A.card → Nonempty (Segments A s) →
    VolumeLE A ((2 : ℤ) ^ (s - 1) * ((A.card : ℤ) - s) + 1)

/-- A planar graph preserves pair-sum equations in both directions. -/
theorem graph_iso {A : Finset ℤ} {f : ℤ → ℤ}
    (hf : IsAddFreimanHom 2 (A : Set ℤ) Set.univ f) :
    IsAddFreimanIso 2 (A : Set ℤ)
      ((fun a => ![a, f a]) '' (A : Set ℤ)) (fun a => ![a, f a]) := by
  rw [isAddFreimanIso_two]
  constructor
  · apply Set.InjOn.bijOn_image
    intro a _ b _ he
    exact congrFun he 0
  · intro a ha b hb c hc d hd
    constructor
    · intro he
      exact congrFun he 0
    · intro he
      funext i
      fin_cases i
      · exact he
      · exact (isAddFreimanHom_two.mp hf).2 a ha b hb c hc d hd he

/-- In dimension one, equality at two distinct arguments forces constancy. -/
theorem constant_of_pair {A : Finset ℤ} (hA : DimOne A) {f : ℤ → ℤ}
    (hf : IsAddFreimanHom 2 (A : Set ℤ) Set.univ f)
    {a b : ℤ} (ha : a ∈ A) (hb : b ∈ A) (hne : a ≠ b) (he : f a = f b) :
    ∀ x ∈ A, f x = f a := by
  obtain ⟨u, t, hu, hline⟩ := hA.2 2 le_rfl (fun x => ![x, f x]) (graph_iso hf)
  have line (x : ℤ) (hx : x ∈ A) : u 0 * x + u 1 * f x = t := by
    simpa [Fin.sum_univ_two] using hline x hx
  have hab : (a : ℝ) - b ≠ 0 := sub_ne_zero.mpr (by exact_mod_cast hne)
  have h0 : u 0 = 0 := by
    have eqn : u 0 * ((a : ℝ) - b) = 0 := by
      have la := line a ha
      rw [he] at la
      rw [mul_sub]
      linarith only [la, line b hb]
    exact (mul_eq_zero.mp eqn).resolve_right hab
  have h1 : u 1 ≠ 0 := by
    obtain ⟨i, hi⟩ := hu
    fin_cases i
    · exact (hi h0).elim
    · exact hi
  intro x hx
  have z : u 1 * ((f x : ℝ) - f a) = 0 := by
    have lx := line x hx
    have la := line a ha
    rw [h0, zero_mul] at lx la
    rw [mul_sub]
    linarith only [lx, la]
  have hreal := sub_eq_zero.mp ((mul_eq_zero.mp z).resolve_left h1)
  exact_mod_cast hreal

/-- Compressed integer labels in the kernel are constant, for any
surjective labelling onto fewer blocks than points. -/
theorem compressed_constant {A : Finset ℤ} (hA : DimOne A)
    {s : ℕ} (hs : s < A.card) (p : ℤ → Fin s)
    (hp : ∀ i, ∃ x ∈ A, p x = i) (z : Fin s → ℤ)
    (hz : IsAddFreimanHom 2 (A : Set ℤ) Set.univ (z ∘ p)) :
    ∀ i j, z i = z j := by
  have hcard : (Finset.univ : Finset (Fin s)).card < A.card := by simpa using hs
  obtain ⟨a, ha, b, hb, hab, he⟩ :=
    Finset.exists_ne_map_eq_of_card_lt_of_maps_to hcard (f := p) (by simp [Set.MapsTo])
  have h := constant_of_pair hA hz ha hb hab (congrArg z he)
  intro i j
  obtain ⟨x, hx, rfl⟩ := hp i
  obtain ⟨y, hy, rfl⟩ := hp j
  exact (h x hx).trans (h y hy).symm

/-- Any diameter estimate in the original coordinates suffices. -/
theorem volumeLE_of_diameter {A : Finset ℤ} {D : ℤ}
    (h : ∀ a ∈ A, ∀ b ∈ A, a - b ≤ D) : VolumeLE A (D + 1) := by
  refine ⟨id, ?_, ?_⟩
  · simpa using (isAddFreimanIso_id (A := (A : Set ℤ)) (n := 2))
  · intro a ha b hb
    exact add_le_add_left (h a ha b hb) 1

/-- The total number of unit cuts in the actual segments is k-s. -/
theorem width_sum {A : Finset ℤ} {s : ℕ} (S : Segments A s) :
    (∑ i, (S.hi i - S.lo i)) = (A.card : ℤ) - s := by
  have hsep : (↑(Finset.univ : Finset (Fin s)) : Set (Fin s)).PairwiseDisjoint
      (fun i => Finset.Icc (S.lo i) (S.hi i)) := by
    intro i _ j _ hne
    apply Finset.disjoint_left.mpr
    intro a ha hb
    have hai := Finset.mem_Icc.mp ha
    have haj := Finset.mem_Icc.mp hb
    rcases lt_or_gt_of_ne hne with hij | hji
    · linarith only [S.separated i j hij, hai.2, haj.1]
    · linarith only [S.separated j i hji, haj.2, hai.1]
  have hc : (A.card : ℤ) = ∑ i, ((S.hi i - S.lo i) + 1) := by
    calc
      (A.card : ℤ) =
          ((Finset.univ.biUnion fun i => Finset.Icc (S.lo i) (S.hi i)).card : ℤ) :=
        congrArg (fun a : Finset ℤ => (a.card : ℤ)) S.cover
      _ = ∑ i, ((S.hi i - S.lo i) + 1) := by
        rw [Finset.card_biUnion hsep, Nat.cast_sum]
        apply Finset.sum_congr rfl
        intro i _
        rw [Int.card_Icc]
        have hi := S.nonempty i
        omega
  rw [Finset.sum_add_distrib] at hc
  simpa using (eq_sub_iff_add_eq.mpr hc.symm :
    (∑ i, (S.hi i - S.lo i)) = (A.card : ℤ) - ∑ _i : Fin s, (1 : ℤ))

/-- The outstanding diameter estimate, stated as a proposition only. -/
def WidthBound : Prop :=
  ∀ (A : Finset ℤ) (s : ℕ), DimOne A → s < A.card → ∀ S : Segments A s,
    ∀ a ∈ A, ∀ b ∈ A, a - b ≤ (2 : ℤ) ^ (s - 1) * ∑ i, (S.hi i - S.lo i)

/-- Conditional reduction. The premise is an explicit argument. -/
theorem conjectureTwo_of_widthBound (h : WidthBound) : ConjectureTwo := by
  intro A s hA hs hS
  obtain ⟨S⟩ := hS
  apply volumeLE_of_diameter
  intro a ha b hb
  rw [← width_sum S]
  exact h A s hA hs S a ha b hb

end SegmentVolume
