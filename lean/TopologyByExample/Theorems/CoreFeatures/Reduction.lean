/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreFeatures.Profile
public import TopologyByExample.Theorems.CoreFeatures.Network
public import TopologyByExample.Theorems.CoreFeatures.Tests

/-!
# Rigid realizations from separable Hausdorff models

Assigning finite chains to a dense countable set preserves all four
signs. It also preserves the two stronger positive witnesses.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreFeatures

open SelectionPrinciples CoverGames

variable {X : Type*} [TopologicalSpace X] {d k g l : Bool}

/-- Distinct labelling preserves the four signs including their stronger witnesses. -/
theorem Profile.labelled (h : Profile X d k g l) {r : X → ℕ} (hr : Labelled.Distinct r) :
    Profile (Labelled r) d k g l where
  dimension := (Labelled.countableDimensional_iff hr).trans h.dimension
  coherent := (Labelled.compactlyCoherent_iff r).trans h.coherent
  sigma hg := by
    have := h.sigma hg
    exact Labelled.sigmaCompact hr
  groupable hg := h.groupable (hg.of_isClosedEmbedding (Labelled.closed_base r))
  network hl := by
    have := h.network hl
    exact Labelled.network hr
  lindelof hl := h.lindelof (kLindelof_closed (Labelled.closed_base r) hl)

/-- Convert any separable Hausdorff realization into a rigid realization
with no infinite chain of proper specializations. -/
theorem Model.rigid (h : Model d k g l) :
    ∃ (F : Type) (_ : TopologicalSpace F), Nonempty F ∧ T0Space F ∧ RigidSpace F ∧
      (¬ ∃ y : ℕ → F, ∀ i, y i ⤳ y (i + 1) ∧ y i ≠ y (i + 1)) ∧ Profile F d k g l := by
  obtain ⟨X, _, _, _, _, hx⟩ := h
  obtain ⟨r, hr, hd⟩ := Labelled.exists_labels X
  exact ⟨Labelled r, inferInstance, inferInstance, inferInstance, Labelled.rigid hr hd,
    Labelled.no_chain r, hx.labelled hr⟩

end TopologyByExample.CoreFeatures
