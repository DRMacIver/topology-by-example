import Engelking.Glossary.Ch4

open Set Topology

namespace Engelking

-- LOCAL DEF: the book's metric on `H`, written as a bare function. The glossary records the
-- metric of `HilbertSpace` only as `dist` (`hilbert_dist_eq`), so the formula is spelled out here.
/-- Engelking 4.1.7. The candidate metric on the Hilbert space `H`: the square root of the sum of the
squared coordinate differences, `ρ(x, y) = (∑ᵢ (xᵢ - yᵢ)²)^{1/2}`. -/
noncomputable def hilbertRho (x y : HilbertSpace) : ℝ :=
  Real.sqrt (∑' i, (x i - y i) ^ 2)

-- The squares of the coordinates of a point of `H` are summable: this is the defining condition
-- of `H`, read off from the `ℓ²` membership of `x`.
private lemma summable_sq_of_hilbert (x : HilbertSpace) : Summable (fun i : ℕ => x i ^ 2) := by
  have h := Memℓp.summable (p := (2 : ENNReal)) (by norm_num) (lp.memℓp x)
  simpa [Real.rpow_two, Real.norm_eq_abs, sq_abs] using h

/-- Engelking 4.1.7. For points `x, y` of `H`, the series defining the distance converges. -/
theorem summable_hilbert_sq_sub (x y : HilbertSpace) :
    Summable (fun i : ℕ => (x i - y i) ^ 2) := by
  refine Summable.of_nonneg_of_le (fun i => sq_nonneg _) (fun i => ?_)
    (((summable_sq_of_hilbert x).mul_left 2).add ((summable_sq_of_hilbert y).mul_left 2))
  nlinarith [sq_nonneg (x i + y i)]

/-- Engelking 4.1.7. Cauchy's inequality for finitely many real numbers: the absolute value of
`∑ aᵢ bᵢ` is at most `(∑ aᵢ²)^{1/2} (∑ bᵢ²)^{1/2}`. -/
theorem abs_sum_mul_le_sqrt_sum_sq_mul_sqrt_sum_sq (k : ℕ) (a b : Fin k → ℝ) :
    |∑ i, a i * b i| ≤ Real.sqrt (∑ i, a i ^ 2) * Real.sqrt (∑ i, b i ^ 2) := by
  rw [← Real.sqrt_mul (Finset.sum_nonneg fun i _ => sq_nonneg (a i))]
  apply Real.abs_le_sqrt
  exact Finset.sum_mul_sq_le_sq_mul_sq _ _ _

-- The series in `hilbertRho` is the `ℓ²`-norm formula for `dist` on `H`, so `hilbertRho` is
-- the Mathlib distance of `H` (bridge `hilbert_dist_eq`).
private lemma hilbertRho_eq_dist (x y : HilbertSpace) : hilbertRho x y = dist x y := by
  rw [hilbertRho, hilbert_dist_eq]

/-- Engelking 4.1.7, condition (M1). The Hilbert-space distance vanishes exactly on the diagonal. -/
theorem hilbertRho_eq_zero_iff (x y : HilbertSpace) : hilbertRho x y = 0 ↔ x = y := by
  rw [hilbertRho_eq_dist, dist_eq_zero]

/-- Engelking 4.1.7, condition (M2). The Hilbert-space distance is symmetric. -/
theorem hilbertRho_comm (x y : HilbertSpace) : hilbertRho x y = hilbertRho y x := by
  rw [hilbertRho_eq_dist, hilbertRho_eq_dist, dist_comm]

/-- Engelking 4.1.7, condition (M3). The Hilbert-space distance satisfies the triangle inequality. -/
theorem hilbertRho_triangle (x y z : HilbertSpace) :
    hilbertRho x z ≤ hilbertRho x y + hilbertRho y z := by
  rw [hilbertRho_eq_dist, hilbertRho_eq_dist, hilbertRho_eq_dist]
  exact dist_triangle x y z

/-- Engelking 4.1.7. The Hilbert-space formula is a metric on `H`. -/
theorem isMetric_hilbertRho : IsMetric hilbertRho := by
  have h : hilbertRho = (dist : HilbertSpace → HilbertSpace → ℝ) :=
    funext fun x => funext fun y => hilbertRho_eq_dist x y
  rw [h]
  exact isMetric_dist

end Engelking
