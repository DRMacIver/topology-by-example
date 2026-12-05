import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_10

open Set Topology

namespace Engelking

/-- Engelking 2.3.28. The identity mapping of the real line onto itself is a closed mapping
(in the sense of 1.4, which includes continuity). -/
theorem isClosedMapping_id_real : IsClosedMapping (id : ℝ → ℝ) := by
  refine isClosedMapping_iff.mpr ⟨continuous_id, fun A hA => ?_⟩
  rw [Set.image_id]
  exact hA

/-- Engelking 2.3.28. The mapping of the real line into the one-point discrete space `{0}`
(modelled as the subspace `{0} ⊆ ℝ`) is a closed mapping. -/
theorem isClosedMapping_const_real_to_zeroPoint :
    IsClosedMapping (fun _ : ℝ => (⟨0, rfl⟩ : ↥({0} : Set ℝ))) := by
  refine isClosedMapping_iff.mpr ⟨continuous_const, fun A _ => ?_⟩
  -- The image of any set under a constant map is either empty or the single point.
  by_cases hA : A.Nonempty
  · obtain ⟨a, ha⟩ := hA
    have himg : (fun _ : ℝ => (⟨0, rfl⟩ : ↥({0} : Set ℝ))) '' A = {⟨0, rfl⟩} := by
      ext y
      constructor
      · rintro ⟨x, _, rfl⟩
        rfl
      · rintro rfl
        exact ⟨a, ha, rfl⟩
    rw [himg]
    exact isClosed_singleton
  · rw [not_nonempty_iff_eq_empty] at hA
    rw [hA, Set.image_empty]
    exact isClosed_empty

/-- Engelking 2.3.28. The Cartesian product of the identity of the real line and the constant
mapping onto the one-point space `{0}`, a mapping of `ℝ × ℝ` into `ℝ × {0}`, is not a closed
mapping. -/
theorem not_isClosedMapping_prod_map_id_const :
    ¬ IsClosedMapping
      (Prod.map (id : ℝ → ℝ) (fun _ : ℝ => (⟨0, rfl⟩ : ↥({0} : Set ℝ)))) := by
  intro h
  -- The hyperbola `xy = 1` is closed in the plane, but its image misses `(0, 0)` while the
  -- image accumulates there along the points `(1/(n+1), n+1)`.
  have hF : IsClosed {p : ℝ × ℝ | p.1 * p.2 = 1} :=
    isClosed_eq (continuous_fst.mul continuous_snd) continuous_const
  have himg := h.2 _ hF
  have h0 : ((0 : ℝ), (⟨0, rfl⟩ : ↥({0} : Set ℝ))) ∈
      closure (Prod.map (id : ℝ → ℝ) (fun _ : ℝ => (⟨0, rfl⟩ : ↥({0} : Set ℝ))) ''
        {p : ℝ × ℝ | p.1 * p.2 = 1}) := by
    refine mem_closure_of_tendsto
      (f := fun n : ℕ => ((1 / ((n : ℝ) + 1)), (⟨0, rfl⟩ : ↥({0} : Set ℝ))))
      (b := Filter.atTop) ?_ ?_
    · exact tendsto_one_div_add_atTop_nhds_zero_nat.prodMk_nhds tendsto_const_nhds
    · refine Filter.Eventually.of_forall fun n => ⟨(1 / ((n : ℝ) + 1), (n : ℝ) + 1), ?_, rfl⟩
      exact one_div_mul_cancel (by positivity)
  rw [himg.closure_eq] at h0
  obtain ⟨p, hp, hp0⟩ := h0
  have h1 : p.1 = 0 := by simpa using congrArg Prod.fst hp0
  have hp1 : p.1 * p.2 = 1 := hp
  rw [h1, zero_mul] at hp1
  exact zero_ne_one hp1

end Engelking
