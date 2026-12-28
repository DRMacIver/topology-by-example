/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionTransfers
public import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.EngelkingIntegration

/-!
# Cozero complements and a failure of F-space separation

Over a perfectly normal space every refined open set has
zero-set closure. Basic disconnectedness of the refinement
would force extremal disconnectedness before refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement ZeroSets

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

theorem zero_closure [PerfectlyNormalSpace X] {U : Set (Space X κ)} (hu : IsOpen U) :
    IsZeroSet (closure U) := by
  rw [codense.closure_eq hu]
  exact IsZeroSet.preimage continuous_toBase (isZeroSet_of_closed_perfectlyNormal isClosed_closure)

theorem cozero [PerfectlyNormalSpace X] : CozeroComplementedSpace (Space X κ) := by
  constructor
  intro U hu
  refine ⟨(closure U)ᶜ, ?_, disjoint_compl_right.mono_left subset_closure, ?_⟩
  · unfold IsCozero
    rw [compl_compl]
    exact zero_closure hu.isOpen
  · intro x
    rw [closure_union]
    exact (em (x ∈ closure U)).imp_right fun h ↦ subset_closure h

theorem extremal [PerfectlyNormalSpace X] [FSpace (Space X κ)] : ExtremallyDisconnected X := by
  have : CozeroComplementedSpace (Space X κ) := cozero
  have : BasicallyDisconnectedSpace (Space X κ) :=
    fSpace_cozeroComplemented_basicallyDisconnected
  constructor
  intro V hv
  have h : IsCozero V := isZeroSet_of_closed_perfectlyNormal hv.isClosed_compl
  have hc := (h.preimage (continuous_toBase (J := ideal X κ))).isClopen_closure
  rw [codense.closure_eq (hv.preimage continuous_toBase)] at hc
  exact (codense.isClopen hc).2

theorem no_f [Nonempty X] [PerfectSpace X] [MetrizableSpace X] :
    ¬FSpace (Space X κ) := by
  intro h
  have := extremal (X := X) (κ := κ)
  have := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := X)
  have := discreteTopology_of_sequentialSpace_of_sequentiallyDiscreteSpace (X := X)
  obtain ⟨p⟩ := ‹Nonempty X›
  exact not_isOpen_singleton p (isOpen_discrete _)

end TopologyByExample.ThinDeletion
