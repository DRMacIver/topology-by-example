import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

/-- Engelking 4.1.P.cauchy-inequality. The Cauchy inequality for finite real sequences:
the absolute value of the sum of the products `a i * b i` is at most the product of the
square roots of the sums of the squares. -/
theorem abs_sum_mul_le_sqrt_sum_sq_mul_sqrt_sum_sq (k : ℕ) (a b : Fin k → ℝ) :
    |∑ i, a i * b i| ≤ Real.sqrt (∑ i, a i ^ 2) * Real.sqrt (∑ i, b i ^ 2) := by
  rw [← Real.sqrt_mul (Finset.sum_nonneg fun i _ => sq_nonneg (a i)), ← Real.sqrt_sq_eq_abs]
  exact Real.sqrt_le_sqrt (Finset.sum_mul_sq_le_sq_mul_sq _ _ _)

end Engelking
