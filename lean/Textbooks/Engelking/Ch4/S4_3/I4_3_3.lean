import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_3.I4_3_2
open Set Topology
namespace Engelking

universe u

/-- Helper: the terms `2^{-(i+1)} ρ_i(x_i, y_i)` of formula (2) are summable. -/
private theorem summable_productTerm' {X : ℕ → Type u} (ρ : ∀ i, X i → X i → ℝ)
    (hnn : ∀ i x y, 0 ≤ ρ i x y) (hle : ∀ i x y, ρ i x y ≤ 1) (x y : ∀ i, X i) :
    Summable (fun i : ℕ => (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i)) := by
  refine Summable.of_nonneg_of_le (fun i => mul_nonneg (by positivity) (hnn i _ _))
    (fun i => mul_le_of_le_one_right (by positivity) (hle i _ _)) ?_
  exact (summable_nat_add_iff 1).mpr summable_geometric_two

/-- Helper: a single term of formula (2) is at most the whole sum. -/
private theorem term_le_productMetric' {X : ℕ → Type u} (ρ : ∀ i, X i → X i → ℝ)
    (hnn : ∀ i x y, 0 ≤ ρ i x y) (hle : ∀ i x y, ρ i x y ≤ 1) (j : ℕ) (x y : ∀ i, X i) :
    (1 / 2 : ℝ) ^ (j + 1) * ρ j (x j) (y j) ≤ productMetric ρ x y := by
  unfold productMetric
  exact (summable_productTerm' ρ hnn hle x y).le_tsum j
    (fun k _ => mul_nonneg (by positivity) (hnn k _ _))

/-- Engelking 4.3.3. Let `(X_i, ρ_i)`, `i = 1, 2, …`, be non-empty metric spaces whose metrics are bounded
by `1`. The Cartesian product with the metric `ρ` of formula (2) (`productMetric`) is totally bounded
if and only if every `(X_i, ρ_i)` is totally bounded. (Lean index `i` is the book's `i + 1`.) -/
theorem isTotallyBoundedMetric_productMetric_iff {X : ℕ → Type u}
    (ρ : ∀ i, X i → X i → ℝ)
    (hρ : ∀ i, IsMetric (ρ i))
    (hne : ∀ i, Nonempty (X i))
    (hbd : ∀ i x y, ρ i x y ≤ 1) :
    IsTotallyBoundedMetric (productMetric ρ) ↔ ∀ i, IsTotallyBoundedMetric (ρ i) := by
  have hnn : ∀ i x y, 0 ≤ ρ i x y := fun i => (hρ i).1.2.1
  -- A base point with coordinates chosen arbitrarily.
  let a : ∀ i, X i := fun i => (hne i).some
  constructor
  · -- Necessity: project an `ε·2^{-(j+1)}`-dense finite set onto the `j`-th coordinate.
    intro hP j ε hε
    obtain ⟨A, hAf, hA⟩ := hP ((1 / 2 : ℝ) ^ (j + 1) * ε) (by positivity)
    refine ⟨(fun y : ∀ i, X i => y j) '' A, hAf.image _, fun x => ?_⟩
    obtain ⟨y, hyA, hy⟩ := hA (Function.update a j x)
    refine ⟨y j, ⟨y, hyA, rfl⟩, ?_⟩
    have h1 := term_le_productMetric' ρ hnn hbd j (Function.update a j x) y
    rw [Function.update_self] at h1
    have hpos : (0 : ℝ) < (1 / 2 : ℝ) ^ (j + 1) := by positivity
    have h2 : (1 / 2 : ℝ) ^ (j + 1) * ρ j x (y j) < (1 / 2 : ℝ) ^ (j + 1) * ε :=
      lt_of_le_of_lt h1 hy
    exact lt_of_mul_lt_mul_left h2 hpos.le
  · -- Sufficiency: approximate each coordinate by finitely many points, keep the first `N`
    -- coordinates varying and freeze the rest at the base point.
    intro hX ε hε
    obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (half_pos hε) (by norm_num : (1 / 2 : ℝ) < 1)
    choose A hAf hAd using fun i => hX i (ε / 2) (half_pos hε)
    let g : (∀ j : Fin N, X (j : ℕ)) → (∀ i, X i) :=
      fun c i => if h : i < N then c ⟨i, h⟩ else a i
    -- Estimate of the sum: the first `N` terms are small, the tail is at most `2^{-N}`.
    have key : ∀ x y : ∀ i, X i, (∀ i, i < N → ρ i (x i) (y i) < ε / 2) →
        productMetric ρ x y < ε := by
      intro x y hxy
      unfold productMetric
      have hsum := summable_productTerm' ρ hnn hbd x y
      rw [← hsum.sum_add_tsum_nat_add N]
      have hg : ∑ i ∈ Finset.range N, (1 / 2 : ℝ) ^ (i + 1) ≤ 1 := by
        calc ∑ i ∈ Finset.range N, (1 / 2 : ℝ) ^ (i + 1)
            = (∑ i ∈ Finset.range N, (1 / 2 : ℝ) ^ i) * (1 / 2) := by
              rw [Finset.sum_mul]
              exact Finset.sum_congr rfl (fun i _ => pow_succ _ _)
          _ ≤ 2 * (1 / 2) := mul_le_mul_of_nonneg_right (sum_geometric_two_le N) (by norm_num)
          _ = 1 := by norm_num
      have h1 : ∑ i ∈ Finset.range N, (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i) ≤ ε / 2 := by
        calc ∑ i ∈ Finset.range N, (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i)
            ≤ ∑ i ∈ Finset.range N, (1 / 2 : ℝ) ^ (i + 1) * (ε / 2) :=
              Finset.sum_le_sum (fun i hi => mul_le_mul_of_nonneg_left
                (hxy i (Finset.mem_range.mp hi)).le (by positivity))
          _ = (∑ i ∈ Finset.range N, (1 / 2 : ℝ) ^ (i + 1)) * (ε / 2) := (Finset.sum_mul _ _ _).symm
          _ ≤ 1 * (ε / 2) := mul_le_mul_of_nonneg_right hg (by positivity)
          _ = ε / 2 := one_mul _
      have hshift : Summable (fun i : ℕ => (1 / 2 : ℝ) ^ (i + N + 1) * ρ (i + N) (x (i + N)) (y (i + N))) :=
        (summable_nat_add_iff N).mpr hsum
      have h2 : ∑' i : ℕ, (1 / 2 : ℝ) ^ (i + N + 1) * ρ (i + N) (x (i + N)) (y (i + N))
          ≤ (1 / 2 : ℝ) ^ N := by
        calc ∑' i : ℕ, (1 / 2 : ℝ) ^ (i + N + 1) * ρ (i + N) (x (i + N)) (y (i + N))
            ≤ ∑' i : ℕ, (1 / 2 : ℝ) ^ (N + 1) * (1 / 2 : ℝ) ^ i := by
              refine Summable.tsum_le_tsum (fun i => ?_) hshift
                (summable_geometric_two.mul_left _)
              have hp : (1 / 2 : ℝ) ^ (i + N + 1) = (1 / 2 : ℝ) ^ (N + 1) * (1 / 2 : ℝ) ^ i := by
                ring
              calc (1 / 2 : ℝ) ^ (i + N + 1) * ρ (i + N) (x (i + N)) (y (i + N))
                  ≤ (1 / 2 : ℝ) ^ (i + N + 1) * 1 :=
                    mul_le_mul_of_nonneg_left (hbd _ _ _) (by positivity)
                _ = (1 / 2 : ℝ) ^ (N + 1) * (1 / 2 : ℝ) ^ i := by rw [mul_one, hp]
          _ = (1 / 2 : ℝ) ^ (N + 1) * 2 := by rw [tsum_mul_left, tsum_geometric_two]
          _ = (1 / 2 : ℝ) ^ N := by ring
      linarith
    refine ⟨g '' Set.pi univ (fun j : Fin N => A (j : ℕ)), ?_, fun x => ?_⟩
    · exact (Set.Finite.pi (fun j : Fin N => hAf (j : ℕ))).image g
    · choose b hbA hbd using fun i => hAd i (x i)
      refine ⟨fun i => if h : i < N then b i else a i, ⟨fun j : Fin N => b (j : ℕ),
        fun j _ => hbA (j : ℕ), ?_⟩, ?_⟩
      · funext i
        by_cases h : i < N <;> simp [g, h]
      · refine key x _ (fun i hi => ?_)
        simp only [hi, ↓reduceDIte]
        exact hbd i

end Engelking
