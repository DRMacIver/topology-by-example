/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses

/-!
# Sequences in the compactified uniform ultrafilter space

Every sequence taking each value only finitely often converges to the added point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Filter Topology

namespace TopologyByExample.CompactUniformUltrafilterOmegaOne

/-- The cofinite neighbourhoods at infinity suffice for sequential compactness. -/
public theorem seqCompactSpace : SeqCompactSpace CompactUniformUltrafilterOmegaOne := by
  refine ⟨fun x _ ↦ ?_⟩
  by_cases h : ∃ y, ∃ᶠ n in atTop, x n = y
  · obtain ⟨y, hy⟩ := h
    obtain ⟨φ, hφ, he⟩ := extraction_of_frequently_atTop hy
    refine ⟨y, mem_univ y, φ, hφ, ?_⟩
    rw [show x ∘ φ = fun _ ↦ y from funext he]
    exact tendsto_const_nhds
  simp only [not_exists, not_frequently] at h
  refine ⟨infty, mem_univ _, id, strictMono_id, ?_⟩
  rw [Function.comp_id, tendsto_nhds]
  intro U ho hi
  rcases ho with he | ⟨-, hf⟩
  · exact (he ▸ hi : infty ∈ (∅ : Set CompactUniformUltrafilterOmegaOne)).elim
  have fin : Uᶜ.Finite := by
    apply ((hf hi).image core).subset
    rintro (_ | y) hy
    · exact ⟨_, hy, rfl⟩
    · exact (hy hi).elim
  filter_upwards [(eventually_all_finite fin).mpr fun y _ ↦ h y] with n hn
  exact not_not.mp fun hx ↦ hn _ hx rfl

end TopologyByExample.CompactUniformUltrafilterOmegaOne
