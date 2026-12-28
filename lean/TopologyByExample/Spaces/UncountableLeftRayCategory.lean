/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UncountableLeftRayCharacter
public import TopologyByExample.Theorems.CompletelyBaire
import TopologyByExample.Theorems.Disconnectedness

/-!
# The proper closed subspaces of the uncountable cofinite sum of left rays

Every proper closed subspace lies in finitely many rows and is scattered.
The whole space is separately Baire by its strong Choquet strategy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.UncountableLeftRays

/-- In a finite union of rows the least point in any represented
row can be isolated. -/
theorem scattered_proper_closed {F : Set Space} (hf : IsClosed F) (hn : F ≠ univ) :
    ScatteredSpace F := by
  obtain ⟨E, he, hE⟩ := hf.isOpen_compl.2 ((ne_univ_iff_exists_notMem F).1 hn)
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  obtain ⟨x, hx⟩ := hs
  let i := x.val.row
  let A := Space.mk i ⁻¹' (Subtype.val '' S)
  obtain ⟨a, ha, hmin⟩ := wellFounded_lt.has_min A ⟨x.val.pos, x, hx, rfl⟩
  obtain ⟨p, hp, heq⟩ := ha
  let W := {z : Space | z.row ∉ E ∨ z.row = i ∧ z.pos ≤ a}
  have ho : IsOpen W := by
    refine ⟨fun j ↦ Topology.IsLowerSet.isOpen_iff_isLowerSet.mpr ?_,
      fun _ ↦ ⟨E, he, fun _ h _ ↦ .inl h⟩⟩
    intro b c h hc
    rcases hc with hi | ⟨hi, hl⟩
    · exact .inl hi
    exact .inr ⟨hi, h.trans hl⟩
  have hpw : p.val ∈ W := heq.symm ▸ (show Space.mk i a ∈ W from .inr ⟨rfl, le_rfl⟩)
  refine ⟨p, hp, _, (ho.preimage continuous_subtypeVal).mem_nhds hpw, ?_⟩
  rintro ⟨⟨j, b⟩, hb⟩ ⟨hw, hs⟩
  rcases hw with hi | ⟨hi, hl⟩
  · exact (hE j hi b hb).elim
  change j = i at hi
  subst j
  have hba : b = a := le_antisymm hl (le_of_not_gt (hmin b ⟨_, hs, rfl⟩))
  subst b
  exact Subtype.ext heq.symm

/-- The whole space and all of its closed subspaces are Baire. -/
theorem completelyBaire : CompletelyBaire Space := by
  intro F hf
  by_cases hn : F = univ
  · subst F
    have := stronglyChoquet
    have : BaireSpace Space := StronglyChoquetSpace.baire
    exact isOpen_univ.baireSpace
  have := scattered_proper_closed hf hn
  exact baireSpace_of_scatteredSpace

end TopologyByExample.UncountableLeftRays
