/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteWinning
public import TopologyByExample.Spaces.TinyBundle004
public import TopologyByExample.Theorems.PointGames

/-!
# Category tests for powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

variable {I X : Type} [TopologicalSpace X]

theorem strong [LocallyCompactSpace X] [RegularSpace X] : StronglyChoquetSpace (I → X) :=
  Turns.strong fun _ ↦ StronglyChoquetSpace.locally_compact

/-- The Baire property descends through each coordinate projection. -/
theorem not_baire [Nonempty I] (h : ¬BaireSpace X) : ¬BaireSpace (I → X) := by
  intro hb
  let i := Classical.arbitrary I
  have he : IsOpenQuotientMap (fun x : I → X ↦ x i) :=
    ⟨fun a ↦ ⟨fun _ ↦ a, rfl⟩, continuous_apply i, isOpenMap_eval i⟩
  exact h he.baireSpace

theorem rat [Nonempty I] : ¬BaireSpace (I → ℚ) := by
  apply not_baire
  intro h
  exact notCountableOfIsOpen (fun x hx ↦ Rationals.not_hasIsolatedPoint ⟨x, hx⟩)
    isOpen_univ univ_nonempty (Set.to_countable univ)

end TopologyByExample.WideDiscrete
