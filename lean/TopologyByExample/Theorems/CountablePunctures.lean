/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteCoverMenger
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.ProjectiveClosed
public import TopologyByExample.Theorems.SparseTwin004
public import Mathlib.Topology.MetricSpace.Polish

/-!
# Deleting a countable dense set obstructs the Menger property

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountablePunctures

noncomputable section

variable {Y : Type} [TopologicalSpace Y] [IsCompletelyMetrizableSpace Y]
  [PerfectSpace Y] [Nonempty Y] {D : Set Y}

/-- The complement of a countable dense set in a nonempty completely
metrizable space with no isolated points cannot be Menger. -/
theorem not_menger (hc : D.Countable) (hd : Dense D) :
    ¬ CoverGames.Wins .point .fin .sequence ↥Dᶜ := by
  intro hm
  have := hc.isGδ_compl.isCompletelyMetrizableSpace
  have : CechCompleteSpace ↥Dᶜ := CechCompleteSpace.of_completelyMetrizable
  obtain ⟨K, hK, he⟩ := isSigmaCompact_iff_sigmaCompactSpace.mpr
    (CechCompleteSpace.sigmaCompact_of_menger hm)
  have hg : IsGδ D := by
    rw [← compl_compl D, ← he, compl_iUnion]
    exact IsGδ.iInter fun n ↦ (hK n).isClosed.isOpen_compl.isGδ
  have h₀ := dense_compl_of_countable_of_baireSpace hc
  obtain ⟨x, hx, hx'⟩ := (dense_of_mem_residual (inter_mem (residual_of_dense_Gδ hg hd)
    (residual_of_dense_Gδ hc.isGδ_compl h₀))).nonempty
  exact hx' hx

/-- A continuous image of a closed Gδ obstructs the projective
Menger property in any normal space. -/
theorem not_projective [SecondCountableTopology Y] {X : Type*} [TopologicalSpace X]
    [NormalSpace X] {S : Set X} (hs : IsClosed S) (hg : IsGδ S)
    (hc : D.Countable) (hd : Dense D) {f : S → ↥Dᶜ} (hf : Continuous f)
    (ho : Function.Surjective f) : ¬ ProjectivelyMenger X := by
  intro h
  exact not_menger hc hd (Projectively.menger_closed.closed_gdelta h hs hg _ f hf ho)

end

end TopologyByExample.CountablePunctures
