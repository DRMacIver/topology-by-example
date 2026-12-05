import Engelking.Glossary.Ch7
open Set Topology
namespace Engelking

/-- The Euclidean distance is the distance of the `L²` space `EuclideanSpace` after the canonical identification. -/
private theorem euclideanDist_eq_dist_toLp {n : ℕ} (x y : Fin n → ℝ) :
    euclideanDist x y = dist (WithLp.toLp 2 x : EuclideanSpace ℝ (Fin n)) (WithLp.toLp 2 y) := by
  rw [EuclideanSpace.dist_eq, euclideanDist]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  simp [Real.dist_eq, sq_abs]

/-- The Euclidean distance is symmetric. -/
private theorem euclideanDist_comm' {n : ℕ} (x y : Fin n → ℝ) :
    euclideanDist x y = euclideanDist y x := by
  rw [euclideanDist_eq_dist_toLp, euclideanDist_eq_dist_toLp, dist_comm]

/-- Every vertex `a j` lies in the simplex it spans. -/
private theorem vertex_mem_simplexSpan {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (j : Fin (m + 1)) :
    a j ∈ simplexSpan a :=
  ⟨fun k => if k = j then 1 else 0, by simp, fun k => by by_cases h : k = j <;> simp [h],
    by simp [ite_smul]⟩

/-- A point of the simplex is no farther from `y` than the farthest vertex (the book's inequality (13)). -/
private theorem euclideanDist_le_of_mem_simplexSpan {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    {x : Fin n → ℝ} (hx : x ∈ simplexSpan a) (y : Fin n → ℝ) (R : ℝ)
    (h : ∀ j, euclideanDist (a j) y ≤ R) : euclideanDist x y ≤ R := by
  obtain ⟨t, ht1, ht0, rfl⟩ := hx
  rw [euclideanDist_eq_dist_toLp]
  have hmem : ∀ j ∈ (Finset.univ : Finset (Fin (m + 1))),
      (WithLp.toLp 2 (a j) : EuclideanSpace ℝ (Fin n)) ∈
        Metric.closedBall (WithLp.toLp 2 y : EuclideanSpace ℝ (Fin n)) R := by
    intro j _
    rw [Metric.mem_closedBall, ← euclideanDist_eq_dist_toLp]
    exact h j
  have hc := (convex_closedBall (WithLp.toLp 2 y : EuclideanSpace ℝ (Fin n)) R).sum_mem
    (z := fun j => (WithLp.toLp 2 (a j) : EuclideanSpace ℝ (Fin n)))
    (fun j _ => ht0 j) ht1 hmem
  have hsum : ∑ j, t j • (WithLp.toLp 2 (a j) : EuclideanSpace ℝ (Fin n)) =
      WithLp.toLp 2 (∑ j, t j • a j) := by
    simp [WithLp.toLp_sum]
  rw [Metric.mem_closedBall, hsum] at hc
  exact hc

/-- Engelking 7.3.App.lemma1. For linearly independent vertices `a₀, …, a_m` in `ℝⁿ`, the diameter of the
simplex `a₀a₁…a_m` (with respect to the Euclidean distance) equals the diameter of the set of its vertices. -/
theorem diamWith_euclideanDist_simplexSpan_eq_diamWith_range {n m : ℕ}
    (a : Fin (m + 1) → (Fin n → ℝ)) (ha : IsLinIndepPoints a) :
    diamWith euclideanDist (simplexSpan a) = diamWith euclideanDist (Set.range a) := by
  -- the argument does not need the linear independence of the vertices
  have _unused := ha
  have hbdd_range : BddAbove ((fun p : (Fin n → ℝ) × (Fin n → ℝ) => euclideanDist p.1 p.2) ''
      (Set.range a ×ˢ Set.range a)) :=
    (((Set.finite_range a).prod (Set.finite_range a)).image _).bddAbove
  -- every vertex pair is at most the diameter of the vertex set
  have hE : ∀ i j, euclideanDist (a i) (a j) ≤ diamWith euclideanDist (Set.range a) := fun i j =>
    le_csSup hbdd_range ⟨(a i, a j), ⟨mem_range_self i, mem_range_self j⟩, rfl⟩
  -- every pair of points of the simplex is at most the diameter of the vertex set
  have hkey : ∀ x ∈ simplexSpan a, ∀ y ∈ simplexSpan a,
      euclideanDist x y ≤ diamWith euclideanDist (Set.range a) := by
    intro x hx y hy
    refine euclideanDist_le_of_mem_simplexSpan a hx y _ fun j => ?_
    rw [euclideanDist_comm']
    refine le_trans (euclideanDist_le_of_mem_simplexSpan a hy (a j) _ fun i => ?_) le_rfl
    exact hE i j
  have hD_bdd : BddAbove ((fun p : (Fin n → ℝ) × (Fin n → ℝ) => euclideanDist p.1 p.2) ''
      (simplexSpan a ×ˢ simplexSpan a)) := by
    refine ⟨diamWith euclideanDist (Set.range a), ?_⟩
    rintro _ ⟨p, ⟨hp1, hp2⟩, rfl⟩
    exact hkey _ hp1 _ hp2
  apply le_antisymm
  · unfold diamWith
    refine csSup_le ⟨euclideanDist (a 0) (a 0), ⟨(a 0, a 0),
      ⟨vertex_mem_simplexSpan a 0, vertex_mem_simplexSpan a 0⟩, rfl⟩⟩ ?_
    rintro _ ⟨p, ⟨hp1, hp2⟩, rfl⟩
    exact hkey _ hp1 _ hp2
  · unfold diamWith
    refine csSup_le ⟨euclideanDist (a 0) (a 0), ⟨(a 0, a 0),
      ⟨mem_range_self 0, mem_range_self 0⟩, rfl⟩⟩ ?_
    rintro _ ⟨⟨x, y⟩, ⟨⟨i, rfl⟩, ⟨j, rfl⟩⟩, rfl⟩
    exact le_csSup hD_bdd ⟨(a i, a j), ⟨vertex_mem_simplexSpan a i, vertex_mem_simplexSpan a j⟩, rfl⟩

end Engelking
