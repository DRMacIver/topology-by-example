/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermFresh
public import TopologyByExample.Cardinals.TinyBundle004

/-!
# The local invariants of a permutation group

To isolate the identity by neighbourhoods one must inspect almost
every coordinate. In a local π-base, finite cylinders chosen inside
its members must test every coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Cardinal Cardinals

namespace Data

variable (d : Data)

theorem pseudo_lower : #d.I ≤ pseudocharacter d.Space := by
  by_contra! hl
  have hp := aleph0_le_pseudocharacter d.Space
  obtain ⟨U, ho, he, hc⟩ := (pseudocharacter_le_iff hp).mp le_rfl (1 : d.Space)
  have step (V : U) : ∃ F, d.cyl 1 F ⊆ V.val := by
    have h : (1 : d.Space) ∈ ⋂₀ U := he.symm ▸ mem_singleton _
    exact d.refine ((ho _ V.property).mem_nhds (mem_sInter.mp h _ V.property))
  choose F hf using step
  obtain ⟨x, y, hxy, h⟩ := d.fresh_pair hp hc hl F
  have hm : (1 : d.Space) * d.transposition x y ∈ ⋂₀ U := by
    apply mem_sInter.mpr
    intro V hv
    exact hf ⟨V, hv⟩ (d.swap_mem (h ⟨V, hv⟩).1 (h ⟨V, hv⟩).2 _)
  rw [he, one_mul, mem_singleton_iff] at hm
  apply hxy
  rw [← d.transposition_apply x y, hm]
  rfl

theorem pi_lower : #d.I ≤ piCharacter d.Space := by
  by_contra! hl
  have hp := aleph0_le_piCharacter d.Space
  obtain ⟨U, ⟨ho, hu⟩, hc⟩ := (piCharacter_le_iff hp).mp le_rfl (1 : d.Space)
  have step (V : U) : ∃ g F, d.cyl g F ⊆ V.val := by
    obtain ⟨hv, g, hg⟩ := ho _ V.property
    exact ⟨g, d.refine (hv.mem_nhds hg)⟩
  choose g F hf using step
  obtain ⟨x, _, -, h⟩ := d.fresh_pair hp hc hl F
  obtain ⟨V, hv, hs⟩ := hu _ (d.window_clopen x x).2 rfl
  exact (h ⟨V, hv⟩).1 (d.prescribed ((hf ⟨V, hv⟩).trans hs))

theorem localCardinals : pseudocharacter d.Space = #d.I ∧ piCharacter d.Space = #d.I ∧
    character d.Space = #d.I := by
  have hu := (character_le_weight _).trans d.weight_le
  exact ⟨((pseudocharacter_le_character _).trans hu).antisymm d.pseudo_lower,
    ((piCharacter_le_character _).trans hu).antisymm d.pi_lower,
    hu.antisymm (d.pi_lower.trans (piCharacter_le_character _))⟩

end Data

end TopologyByExample.PointwisePerm
