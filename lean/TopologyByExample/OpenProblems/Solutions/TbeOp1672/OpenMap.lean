/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1672.OpenProjection
public import TopologyByExample.OpenProblems.Solutions.TbeOp1672.Geometry
public import Mathlib.Topology.Order.IntermediateValue

/-!
# The height map on the winding compactum

The reciprocal height parametrizes each closed strip by a homeomorphism. Coverage of the
seams and the shrinking diameters of the panels yield openness of the height map.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1672

private noncomputable def heightHomeo (n : ℕ) : I ≃ₜ Icc (seam (n + 1)) (seam n) := by
  let f (v : I) : Icc (seam (n + 1)) (seam n) :=
    ⟨height n v, height_one n ▸ (strictAnti_height n).antitone v.property.2,
      (strictAnti_height n).antitone v.property.1⟩
  have hc : Continuous f := (continuous_height n).subtype_mk _
  have hinj : Function.Injective f := fun _ _ h =>
    (strictAnti_height n).injective (congrArg Subtype.val h)
  have hsur : Function.Surjective f := by
    intro t
    have ht : t.val ∈ Icc (height n 1) (height n 0) := by
      rw [height_one]
      exact t.property
    obtain ⟨v, _, hv⟩ := intermediate_value_Icc' (show (0 : I) ≤ 1 from zero_le_one)
      (continuous_height n).continuousOn ht
    exact ⟨v, Subtype.ext hv⟩
  exact (Equiv.ofBijective f ⟨hinj, hsur⟩).toHomeomorphOfContinuousClosed hc hc.isClosedMap

/-- The projection onto height is open on the winding space. -/
theorem isOpenMap_height_projection :
    IsOpenMap (fun p : spaceSet => p.val.1) := by
  apply isOpenMap_panel_projection spaceSet seam seam_zero strictAnti_seam tendsto_seam
    heightHomeo point continuous_point (fun _ _ _ => rfl)
    (fun n i q => panel_subset n i (mem_range_self q))
  · intro n p hp
    exact slab_coverage p.prop hp.1 hp.2
  · intro n θ
    exact seam_coverage n 0 (Or.inl rfl) θ
  · intro ε hε
    filter_upwards [panels_small hε] with n hn i q
    exact (le_max_right _ _).trans_lt (hn i _ (mem_range_self q) _ (mem_range_self (0, q.2)))

end TopologyByExample.OpenProblems.Solutions.TbeOp1672
