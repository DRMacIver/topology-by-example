/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceBasis
public import TopologyByExample.Spaces.SplitSequenceSize

/-!
# Disjoint singleton patches

Give each direction its own point of a discrete fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Cardinal

/-- A discrete copy of the set of directions. -/
abbrev Tags (X : Type) := WithDiscreteTopology (Direction X)

/-- Distinct directions use distinct singletons, independently of the level. -/
def discrete (X : Type) : Data X (Tags X) where
  patch d _ := {WithTopology.toTopology ⊥ d}
  clopen _ _ := ⟨isClosed_singleton, isOpen_discrete _⟩
  inhabited _ _ := singleton_nonempty _
  apart _ _ h := ⟨0, fun _ _ ↦ disjoint_singleton.mpr fun he ↦
    h (congrArg WithTopology.ofTopology he)⟩

theorem discrete_separate (X : Type) : (discrete X).SeparatePatches := by
  intro d e h u _
  exact disjoint_singleton.mpr fun he ↦ h (congrArg WithTopology.ofTopology he)

theorem tags_size {X : Type} (h : #X ≤ 𝔠) : #(Tags X) ≤ 𝔠 := by
  rw [mk_congr (WithTopology.equiv (Direction X) ⊥)]
  exact Direction.size h

theorem discrete_weight {X : Type} (h : #X ≤ 𝔠) :
    WeightAtMostContinuum (discrete X).Space := by
  have : Develop.Developable (Tags X) := Develop.metric
  exact (discrete X).weight h (tags_size h)

end TopologyByExample.SplitSequences.Data
