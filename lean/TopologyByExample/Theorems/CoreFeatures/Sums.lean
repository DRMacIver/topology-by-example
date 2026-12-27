/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreFeatures.Profile
public import TopologyByExample.Operators.SumExtendedTransfers
public import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Disjoint sums for the four prescribed signs

Each of the four coordinates takes the conjunction of the two signs.
The positive covering witnesses pass to finite sums. For the negative
cases use heredity on the closed summands.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreFeatures

open SelectionPrinciples CoverGames SumExtendedTransfers

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {d k g l d' k' g' l' : Bool}

/-- The coordinatewise conjunction of profiles is realized on the sum. -/
theorem Profile.sum (h : Profile X d k g l) (h' : Profile Y d' k' g' l') :
    Profile (X ⊕ Y) (d && d') (k && k') (g && g') (l && l') where
  dimension := by
    rw [PolishSpaces.sum_countableDimensional_iff, h.dimension, h'.dimension, Bool.and_eq_true]
  coherent := by
    rw [compactlyCoherentSpace_sum_iff, h.coherent, h'.coherent, Bool.and_eq_true]
  sigma hg := by
    obtain ⟨hx, hy⟩ := Bool.and_eq_true _ _ |>.mp hg
    have := h.sigma hx
    have := h'.sigma hy
    infer_instance
  groupable hg := (Bool.and_eq_true _ _).mpr
    ⟨h.groupable hg.of_sum.1, h'.groupable hg.of_sum.2⟩
  network hl := by
    obtain ⟨hx, hy⟩ := (Bool.and_eq_true _ _).mp hl
    exact countableKNetwork_sum_iff.mpr ⟨h.network hx, h'.network hy⟩
  lindelof hl := (Bool.and_eq_true _ _).mpr
    ⟨h.lindelof (kLindelof_closed .inl hl), h'.lindelof (kLindelof_closed .inr hl)⟩

/-- Separable Hausdorff models can be combined by taking their sum. -/
theorem Model.sum (h : Model d k g l) (h' : Model d' k' g' l') :
    Model (d && d') (k && k') (g && g') (l && l') := by
  obtain ⟨X, _, _, _, _, hx⟩ := h
  obtain ⟨Y, _, _, _, _, hy⟩ := h'
  exact ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance, inferInstance, hx.sum hy⟩

end TopologyByExample.CoreFeatures
