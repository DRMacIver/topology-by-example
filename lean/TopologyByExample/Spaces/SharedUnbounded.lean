/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SharedUltrafilter

/-!
# An unbounded continuous function on the space of two ultrafilter limits

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SharedUltrafilter

open Space

/-- On the indices outside a large set, take the index as the value. -/
theorem not_pseudocompact : ¬ PseudocompactSpace Space := by
  classical
  intro _
  have h := ThetaSpace.not_tendsto_hyperfilter id
  rw [tendsto_def] at h
  push Not at h
  obtain ⟨A, ha, hna⟩ := h
  let f : Space → ℝ
    | tip _ => 0
    | dot _ n => if n ∈ A then 0 else n
  have hc : Continuous f := by
    apply continuous_def.mpr
    intro U _ b hb i _
    exact mem_of_superset ha fun n hn ↦ by simpa [f, hn] using hb
  obtain ⟨M, hm⟩ := (PseudocompactSpace.bddAbove_and_bddBelow_range ⟨f, hc⟩).1
  obtain ⟨N, hn⟩ := exists_nat_gt M
  apply hna
  refine mem_atTop_sets.mpr ⟨N, fun n hN ↦ ?_⟩
  by_contra h
  have he : f (dot none n) ≤ M := hm ⟨dot none n, rfl⟩
  change n ∉ A at h
  simp only [f, ite_eq_right h] at he
  exact (not_le_of_gt hn) ((Nat.cast_le.mpr hN).trans he)

end TopologyByExample.SharedUltrafilter
