/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaLabels.Rules
public import TopologyByExample.Theorems.AlphaLabels.Proper
public import TopologyByExample.Theorems.AlphaLabels.Height
import all TopologyByExample.Theorems.AlphaProfile
import all TopologyByExample.Theorems.CantorBendixsonRank

/-!
# Complete classification of ordinary, moving and proper image profiles

There are thirty-one triples. In the last two positions the
moving test and the proper image test always agree. Within those
constraints any pair of weakenings is possible under the stated
cardinal hypothesis. All examples can have the same derivative,
a countable compact space of height three.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics Labels CompactSum

/-- The restrictions hold for every Hausdorff space. -/
theorem profileConditions (X : Type*) [TopologicalSpace X] [T2Space X] :
    ProfileConditions (fun k ↦ ProperImages k X) (Motion.Level X) (fun k ↦ Space k X) := by
  obtain ⟨hp, hm, hq, ha, hb⟩ := Motion.hierarchy X
  exact ⟨hp, hm, hq, ha, hb, fun _ he ↦ (Motion.proper_iff he).mpr⟩

/-- The three-profile theorem. Even the derivative can be kept fixed.
The answer for proper maps with first countable fibres is attained
by collapsing this derivative, and agrees with that for all proper maps. -/
theorem profiles (h : pseudoIntersectionNumber = 𝔠) (P M Q : Kind → Prop) :
    ProfileConditions P M Q ↔
      ∃ (X : Type) (_ : TopologicalSpace X) (e : Labels.Base → X),
        Countable X ∧ T2Space X ∧ SequentialSpace X ∧ IsClosedEmbedding e ∧
        cbDerivedSet univ = range e ∧ cbDerivedSetIter 4 (univ : Set X) = ∅ ∧
        (P .four → StronglyFrechetUrysohn (ℕ → X)) ∧
        ∀ k, (ProperImages k X ↔ P k) ∧ (AllProperImages k X ↔ P k) ∧
          (Motion.Level X k ↔ M k) ∧ (Space k X ↔ Q k) := by
  constructor
  · intro hp
    obtain ⟨W, hw, hr⟩ := Base.rules hp
    have : Countable Labels.Base := Base.countable
    have : SecondCountableTopology Labels.Base :=
      secondCountableTopology_of_countable_of_locallyCompact_of_t2
    obtain ⟨X, t, e, ht, hs, he, hg⟩ := Labels.realize h Base.assign hw
    have hd := he.layers_eq Base.covers 0
    rw [cbDerivedSetIter, cbDerivedSetIter, image_univ] at hd
    exact ⟨X, t, e, he.small, ht, hs, he.embedding, hd, he.height Base.height,
      fun h ↦ hg ((hr _).1.mpr h), fun k ↦ ⟨he.proper_iff.trans (hr k).1,
        he.all_iff.trans (hr k).1, he.motion_iff.trans (hr k).2.1,
        he.space_iff.trans (hr k).2.2⟩⟩
  rintro ⟨X, _, _, _, _, _, _, _, _, _, he⟩
  have hp : (fun k ↦ ProperImages k X) = P := funext fun k ↦ propext (he k).1
  have hm : Motion.Level X = M := funext fun k ↦ propext (he k).2.2.1
  have hq : (fun k ↦ Space k X) = Q := funext fun k ↦ propext (he k).2.2.2
  rw [← hp, ← hm, ← hq]
  exact profileConditions X

end TopologyByExample.Alpha
