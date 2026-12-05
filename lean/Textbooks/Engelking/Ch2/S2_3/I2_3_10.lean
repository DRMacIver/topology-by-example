import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

/-- Engelking 2.3.10. The projection of the real plane onto the first coordinate axis is not a
closed mapping (in the sense of 1.4, which includes continuity). -/
theorem not_isClosedMapping_fst_real_plane :
    ¬ IsClosedMapping (Prod.fst : ℝ × ℝ → ℝ) := by
  intro h
  -- The hyperbola `xy = 1` is closed in the plane, but its image under the projection
  -- misses `0` while still accumulating there: the points `(1/(n+1), n+1)` project onto
  -- a sequence tending to `0`.
  have hF : IsClosed {p : ℝ × ℝ | p.1 * p.2 = 1} :=
    isClosed_eq (continuous_fst.mul continuous_snd) continuous_const
  have himg := h.2 _ hF
  have h0 : (0 : ℝ) ∈ closure (Prod.fst '' {p : ℝ × ℝ | p.1 * p.2 = 1}) := by
    refine mem_closure_of_tendsto (f := fun n : ℕ => 1 / ((n : ℝ) + 1))
      tendsto_one_div_add_atTop_nhds_zero_nat ?_
    exact Filter.Eventually.of_forall fun n =>
      ⟨(1 / ((n : ℝ) + 1), (n : ℝ) + 1), one_div_mul_cancel (by positivity), rfl⟩
  rw [himg.closure_eq] at h0
  obtain ⟨p, hp, hp0⟩ := h0
  have hp1 : p.1 * p.2 = 1 := hp
  rw [show p.1 = 0 from hp0, zero_mul] at hp1
  exact zero_ne_one hp1

end Engelking
