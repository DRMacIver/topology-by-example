/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Remainder
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.PolishSpacesCore
import Mathlib.Tactic.TypeStar

/-!
# Dispersion sets and countable remainders

A countable dispersion set pulls back along a topological embedding.
In the other direction one can absorb countably many extra points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

/-- Pull a dispersion set back along an embedding. -/
theorem pull_dispersion {Y X : Type*} [TopologicalSpace Y] [TopologicalSpace X]
    {f : Y → X} (hf : IsEmbedding f) (h : HasCountableDispersionSet X) :
    HasCountableDispersionSet Y := by
  obtain ⟨D, hd, ht⟩ := h.exists_set
  refine ⟨f ⁻¹' D, hd.preimage hf.injective, fun S hs hc x hx y hy ↦ ?_⟩
  exact hf.injective (ht _ (image_subset_iff.mpr hs) (hc.image _ hf.continuous.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

/-- Countably many additional points do not affect existence of a countable dispersion set. -/
theorem dispersion {Y X : Type*} [TopologicalSpace Y] [TopologicalSpace X]
    {f : Y → X} (hf : IsEmbedding f) (hc : (range f)ᶜ.Countable) :
    HasCountableDispersionSet X ↔ HasCountableDispersionSet Y := by
  refine ⟨pull_dispersion hf, fun h ↦ ?_⟩
  obtain ⟨D, hd, ht⟩ := h.exists_set
  refine ⟨(range f)ᶜ ∪ f '' D, hc.union (hd.image f), ?_⟩
  intro S hs
  apply (hf.isTotallyDisconnected_image.mpr ht) S
  intro x h
  have hx := hs h
  have hr : x ∈ range f := by_contra fun hn ↦ hx (.inl hn)
  obtain ⟨y, rfl⟩ := hr
  exact ⟨y, fun h ↦ hx (.inr (mem_image_of_mem _ h)), rfl⟩

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] (D : Rows Y I) [Countable I]

theorem countable_dispersion (h : HasCountableDispersionSet Y) :
    HasCountableDispersionSet D.Space := by
  refine (dispersion D.open_base.isEmbedding ?_).mpr h
  rw [D.remainder]
  exact countable_range _

theorem line_dispersion (P : Rows ℝ I) : HasCountableDispersionSet P.Space := by
  have : EmbeddableInRealLine ℝ := ⟨id, IsEmbedding.id⟩
  exact P.countable_dispersion PolishSpaces.embeddableInRealLine_hasCountableDispersionSet

end Rows

end TopologyByExample.LineBridges
