/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProductiveMichael
public import TopologyByExample.Theorems.RothbergerCompact
public import TopologyByExample.Theorems.ProjectiveProperties
public import TopologyByExample.Theorems.FunctionallyCountableRothberger
public import TopologyByExample.Operators.StrategicMenger

/-!
# Cantor copies, productive Lindelöfness and Rothberger selection

Apply the Michael modification obstruction to real images
of a projectively Rothberger space. Productive Lindelöfness
forces all these images to be countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

open CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- Every compact subset is countable under Rothberger selection
and countable pseudocharacter. -/
theorem CompactSetsCountable.of_rothberger (h : Wins .point .one .sequence X)
    (hd : ∀ x : X, IsGδ ({x} : Set X)) : CompactSetsCountable X :=
  fun _ hk ↦ RothbergerCompact.countable h hd hk

/-- A Hausdorff Rothberger space cannot contain a Cantor copy. -/
theorem ContainsCantorSet.not_rothberger [T2Space X] (h : ContainsCantorSet X) :
    ¬ Wins .point .one .sequence X := by
  obtain ⟨f, hf⟩ := h
  intro hr
  exact not_scattered_cantor (ScatteredSpace.of_compact_rothberger
    (SumMenger.closed (hf.continuous.isClosedEmbedding hf.injective) hr))

/-- Productive Lindelöfness and projective Rothberger selection
imply functional countability. -/
theorem FunctionallyCountable.of_productive_projectivelyRothberger
    (h : ProductivelyLindelof X) (hr : ProjectivelyRothberger X) :
    FunctionallyCountable X := by
  intro f hf
  have hp := h.image hf.rangeFactorization rangeFactorization_surjective
  exact countable_coe_iff.mp (hp.countable_of_compactSetsCountable
    (CompactSetsCountable.of_rothberger (hr.range_image hf) fun _ ↦ isClosed_singleton.isGδ))

end TopologyByExample
