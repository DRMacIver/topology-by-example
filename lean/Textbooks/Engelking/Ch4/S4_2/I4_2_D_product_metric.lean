import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

/-- A bound `ρ(x, y) ≤ 1` for every pair of points, extracted from `δ(X) < 1`. -/
private theorem le_one_of_isBoundedByReal_one {X : Type u} {ρ : X → X → ℝ}
    (h : IsBoundedByReal ρ 1) (x y : X) : ρ x y ≤ 1 := by
  have h1 : ENNReal.ofReal (ρ x y) ≤ diam ρ univ :=
    le_iSup₂_of_le x (mem_univ x) (le_iSup₂_of_le y (mem_univ y) le_rfl)
  exact (ENNReal.ofReal_lt_ofReal_iff'.mp (h1.trans_lt h)).1.le

/-- The `i`-th term `2^{-(i+1)} ρ_i(x_i, y_i)` of formula (2) is summable when the `ρ_i` are
nonnegative and bounded by `1`. -/
private theorem summable_productTerm {X : ℕ → Type u} (ρ : ∀ i, X i → X i → ℝ)
    (hnn : ∀ i x y, 0 ≤ ρ i x y) (hle : ∀ i x y, ρ i x y ≤ 1) (x y : ∀ i, X i) :
    Summable (fun i : ℕ => (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i)) := by
  refine Summable.of_nonneg_of_le (fun i => mul_nonneg (by positivity) (hnn i _ _))
    (fun i => mul_le_of_le_one_right (by positivity) (hle i _ _)) ?_
  exact (summable_nat_add_iff 1).mpr summable_geometric_two

/-- Engelking 4.2.D.product-metric. Given a sequence of metrizable spaces `X i` with metrics `ρ i`
bounded by `1`, the formula `ρ(x, y) = Σ 2^{-i} ρ_i(x_i, y_i)` (formula (2)) is a metric on the
Cartesian product `∏ X i`. -/
theorem isMetric_productMetric {X : ℕ → Type u} [∀ i, TopologicalSpace (X i)]
    (hX : ∀ i, IsMetrizable (X i))
    (ρ : ∀ i, X i → X i → ℝ)
    (hρ : ∀ i, IsMetricOn (ρ i))
    (hbd : ∀ i, IsBoundedByReal (ρ i) 1) :
    IsMetric (productMetric ρ) := by
  have _hXused := hX
  have hm : ∀ i, IsMetric (ρ i) := fun i => (hρ i).1
  have hnn : ∀ i (a b : X i), 0 ≤ ρ i a b := fun i a b => (hm i).1.2.1 a b
  have hle : ∀ i (a b : X i), ρ i a b ≤ 1 := fun i a b => le_one_of_isBoundedByReal_one (hbd i) a b
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · intro x
    have h0 : ∀ i, ρ i (x i) (x i) = 0 := fun i => (hm i).1.1 (x i)
    unfold productMetric
    simp [h0]
  · intro x y
    exact tsum_nonneg fun i => mul_nonneg (by positivity) (hnn i _ _)
  · intro x y
    unfold productMetric
    exact tsum_congr fun i => by rw [(hm i).1.2.2.1 (x i) (y i)]
  · intro x y z
    unfold productMetric
    rw [← Summable.tsum_add (summable_productTerm ρ hnn hle x y)
      (summable_productTerm ρ hnn hle y z)]
    refine Summable.tsum_le_tsum (fun i => ?_) (summable_productTerm ρ hnn hle x z)
      ((summable_productTerm ρ hnn hle x y).add (summable_productTerm ρ hnn hle y z))
    rw [← mul_add]
    exact mul_le_mul_of_nonneg_left ((hm i).1.2.2.2 (x i) (y i) (z i)) (by positivity)
  · intro x y h
    funext i
    have hle0 : (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i) ≤ 0 := by
      have := (summable_productTerm ρ hnn hle x y).le_tsum i
        (fun j _ => mul_nonneg (by positivity) (hnn j _ _))
      unfold productMetric at h
      rw [h] at this
      exact this
    have hpos : (0 : ℝ) < (1 / 2 : ℝ) ^ (i + 1) := by positivity
    have hr : ρ i (x i) (y i) ≤ 0 := by
      by_contra hc
      have := mul_pos hpos (not_le.mp hc)
      linarith
    exact (hm i).2 (x i) (y i) (le_antisymm hr (hnn i _ _))

end Engelking
