import Engelking.Glossary.Ch7
open Set Topology
namespace Engelking

/-- The Euclidean distance is the distance of the corresponding points of `EuclideanSpace ℝ (Fin n)`. -/
private lemma euclideanDist_eq_dist_toLp {n : ℕ} (x y : Fin n → ℝ) :
    euclideanDist x y = dist (WithLp.toLp 2 x : EuclideanSpace ℝ (Fin n)) (WithLp.toLp 2 y) := by
  rw [EuclideanSpace.dist_eq]
  unfold euclideanDist
  congr 1
  simp [Real.dist_eq, sq_abs]

/-- Engelking 7.3.App.ineq-13. For a simplex spanned by linearly independent vertices `a₀, …, a_m` in `ℝⁿ`,
a point `x` with barycentric coordinates `λ₀, …, λ_m` and an arbitrary point `y` of `ℝⁿ`, the Euclidean
distance from `x` to `y` is at most the largest of the Euclidean distances from the vertices to `y`. -/
theorem euclideanDist_le_sup_vertices_of_barycentricCoordsOf {n m : ℕ}
    (a : Fin (m + 1) → (Fin n → ℝ)) (ha : IsLinIndepPoints a)
    (x : Fin n → ℝ) (lam : Fin (m + 1) → ℝ) (hlam : IsBarycentricCoordsOf a x lam)
    (y : Fin n → ℝ) :
    euclideanDist x y ≤ Finset.univ.sup' Finset.univ_nonempty (fun j => euclideanDist (a j) y) := by
  -- Linear independence is not needed for this estimate.
  have _ha := ha
  set M : ℝ := Finset.univ.sup' Finset.univ_nonempty (fun j => euclideanDist (a j) y) with hM
  have hx : (WithLp.toLp 2 x : EuclideanSpace ℝ (Fin n)) = ∑ j, lam j • WithLp.toLp 2 (a j) := by
    rw [hlam.2.2]
    simp
  have hY : (WithLp.toLp 2 y : EuclideanSpace ℝ (Fin n)) = ∑ j, lam j • WithLp.toLp 2 y := by
    rw [← Finset.sum_smul, hlam.1, one_smul]
  have key : (WithLp.toLp 2 x : EuclideanSpace ℝ (Fin n)) - WithLp.toLp 2 y
      = ∑ j, lam j • (WithLp.toLp 2 (a j) - WithLp.toLp 2 y) := by
    rw [hx]
    simp only [smul_sub, Finset.sum_sub_distrib]
    rw [← hY]
  have hle : ∀ j, euclideanDist (a j) y ≤ M := fun j =>
    Finset.le_sup' (fun j => euclideanDist (a j) y) (Finset.mem_univ j)
  rw [euclideanDist_eq_dist_toLp, dist_eq_norm, key]
  calc ‖∑ j, lam j • (WithLp.toLp 2 (a j) - WithLp.toLp 2 y)‖
      ≤ ∑ j, ‖lam j • (WithLp.toLp 2 (a j) - WithLp.toLp 2 y)‖ := norm_sum_le _ _
    _ = ∑ j, lam j * ‖WithLp.toLp 2 (a j) - WithLp.toLp 2 y‖ := by
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [norm_smul, Real.norm_of_nonneg (hlam.2.1 j)]
    _ ≤ ∑ j, lam j * M := by
        refine Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_left ?_ (hlam.2.1 j)
        rw [← dist_eq_norm, ← euclideanDist_eq_dist_toLp]
        exact hle j
    _ = M := by rw [← Finset.sum_mul, hlam.1, one_mul]

end Engelking
