/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecMartin.Classes
public import TopologyByExample.Theorems.NodecMartin.Modification
import TopologyByExample.Axioms.CichonDiagram

/-!
# Martin's axiom and the size of nodec spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecMartin

open Cardinal CardinalCharacteristics SetTheory CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- Concentration on the nonisolated points yields the full Lindelöf
Gδ modification, even when uncountably many points are isolated. -/
theorem lindelof_modification [T2Space X] (hm : MartinsAxiomKappa ℵ₁)
    (hn : NodecSpace X) (he : ∀ D : Set X, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) :
    LindelofGDeltaModification X :=
  of_few (maAlephOne_implies_not_boundingNumber_eq_aleph_one hm) (few hm hn he) he

variable [CountableSpread X] (hm : MartinsAxiomKappa ℵ₁) (hn : NodecSpace X)
include hm hn

theorem r1_network [R1Space X] : CountableNetwork X :=
  (profile hm hn (.inl inferInstance)).1

theorem pseudo_network [PseudonormalSpace X] : CountableNetwork X :=
  (profile hm hn (.inr (.inl inferInstance))).1

theorem cwh_network [CollectionwiseHausdorffSpace X] : CountableNetwork X :=
  (profile hm hn (.inr (.inr inferInstance))).1

theorem r1_markov [R1Space X] : Wins .point .one .current X :=
  (profile hm hn (.inl inferInstance)).2.2.1

theorem pseudo_markov [PseudonormalSpace X] : Wins .point .one .current X :=
  (profile hm hn (.inr (.inl inferInstance))).2.2.1

theorem cwh_markov [CollectionwiseHausdorffSpace X] : Wins .point .one .current X :=
  (profile hm hn (.inr (.inr inferInstance))).2.2.1

theorem pseudo_countable [PseudonormalSpace X] [T0Space X] : Countable X :=
  t0 hm hn NodecDensity.pseudo

theorem cwh_countable [CollectionwiseHausdorffSpace X] [T0Space X] : Countable X :=
  t0 hm hn NodecDensity.cwh

end TopologyByExample.NodecMartin
