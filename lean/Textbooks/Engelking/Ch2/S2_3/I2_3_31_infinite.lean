import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_30

open Set Topology

namespace Engelking

/-- Engelking 2.3.31.infinite (auxiliary). For `i : ℕ`, the mapping `f_i : ℕ → D` sending `j` to
`1` when `j ≤ i` and to `0` when `j > i`. Here `D = TwoPoint` and `1` is `true`, `0` is `false`.
Indices run over `ℕ` from `0`, not from `1` as in the book. -/
-- LOCAL DEF
def stepMap (i : ℕ) : ℕ → TwoPoint :=
  fun j => if j ≤ i then (true : TwoPoint) else (false : TwoPoint)

/-- Engelking 2.3.31.infinite. Each mapping `f_i : ℕ → D` of the family is closed. -/
theorem isClosedMapping_stepMap (i : ℕ) : IsClosedMapping (stepMap i) :=
  ⟨continuous_of_discreteTopology, fun _ _ => isClosed_discrete _⟩

/-- Engelking 2.3.31.infinite. The diagonal `f = △_{i} f_i : ℕ → D^{ℵ₀}` takes `j` to the point
whose `i`-th coordinate is `1` exactly when `j ≤ i`. -/
theorem diagonalMap_stepMap_apply_eq_true_iff (j i : ℕ) :
    diagonalMap (Y := fun _ : ℕ => TwoPoint) stepMap j i = (true : TwoPoint) ↔ j ≤ i := by
  show (if j ≤ i then (true : TwoPoint) else (false : TwoPoint)) = true ↔ j ≤ i
  by_cases h : j ≤ i <;> simp [h]

/-- Engelking 2.3.31.infinite. For every `k`, the point of `D^{ℵ₀}` with `0` in coordinates
`i < k` and `1` in coordinates `i ≥ k` lies in the image of the diagonal. -/
theorem mem_range_diagonalMap_stepMap (k : ℕ) :
    (fun i : ℕ => if k ≤ i then (true : TwoPoint) else (false : TwoPoint)) ∈
      Set.range (diagonalMap (Y := fun _ : ℕ => TwoPoint) stepMap) :=
  -- the witness is the index `k` itself: coordinate `i` of `f k` is `stepMap i k`
  ⟨k, rfl⟩

/-- Engelking 2.3.31.infinite. The point of `D^{ℵ₀}` whose coordinates are all `0` is not in the
image of the diagonal. -/
theorem zero_point_not_mem_range_diagonalMap_stepMap :
    (fun _ : ℕ => (false : TwoPoint)) ∉
      Set.range (diagonalMap (Y := fun _ : ℕ => TwoPoint) stepMap) := by
  rintro ⟨j, hj⟩
  have h := congrFun hj j
  simp [diagonalMap, stepMap] at h

/-- Engelking 2.3.31.infinite. The image of the diagonal `f` is not closed in `D^{ℵ₀}`. -/
theorem not_isClosed_range_diagonalMap_stepMap :
    ¬ IsClosed (Set.range (diagonalMap (Y := fun _ : ℕ => TwoPoint) stepMap)) := by
  intro hc
  -- the points `p_k` (with `1` exactly on coordinates `≥ k`) converge to the all-zero point
  set p : ℕ → (ℕ → TwoPoint) := fun k i => if k ≤ i then (true : TwoPoint) else (false : TwoPoint)
    with hp
  have hconv : Filter.Tendsto p Filter.atTop
      (nhds (show ℕ → TwoPoint from fun _ => (false : TwoPoint))) := by
    rw [tendsto_pi_nhds]
    intro i
    -- each coordinate is eventually constant equal to `0`
    refine tendsto_const_nhds.congr' (Filter.eventually_atTop.2 ⟨i + 1, fun k hk => ?_⟩)
    have : ¬ k ≤ i := by omega
    simp only [hp]
    exact (ite_eq_right this).symm
  have hmem : ∀ᶠ k in Filter.atTop,
      p k ∈ Set.range (diagonalMap (Y := fun _ : ℕ => TwoPoint) stepMap) :=
    Filter.Eventually.of_forall fun k => mem_range_diagonalMap_stepMap k
  exact zero_point_not_mem_range_diagonalMap_stepMap (hc.mem_of_tendsto hconv hmem)

/-- Engelking 2.3.31.infinite. The diagonal `f = △_{i} f_i : ℕ → D^{ℵ₀}` of the closed mappings
`f_i` is not a closed mapping, so Proposition 2.3.30 fails for infinite diagonals. -/
theorem not_isClosedMapping_diagonalMap_stepMap :
    ¬ IsClosedMapping (diagonalMap (Y := fun _ : ℕ => TwoPoint) stepMap) := by
  intro h
  apply not_isClosed_range_diagonalMap_stepMap
  have := h.2 Set.univ isClosed_univ
  rwa [Set.image_univ] at this

end Engelking
