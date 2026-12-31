/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Analysis.Complex.Circle

/-!
# Transporting ambient self-map criteria to the continuum itself

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

variable {K : Set ℂ}

/-- An ambient representative of a self-map, with no restriction outside
the domain. -/
def ambient (f : K → K) (x : ℂ) : ℂ := by
  classical
  exact if h : x ∈ K then (f ⟨x, h⟩).val else x

theorem ambient_apply (f : K → K) {x : ℂ} (hx : x ∈ K) :
    ambient f x = (f ⟨x, hx⟩).val := by
  rw [ambient, dite_eq_left hx]

theorem ambient_maps (f : K → K) : MapsTo (ambient f) K K := by
  intro x hx
  rw [ambient_apply f hx]
  exact (f ⟨x, hx⟩).property

theorem ambient_continuous {f : K → K} (hf : Continuous f) :
    ContinuousOn (ambient f) K := by
  refine continuousOn_iff_continuous_domRestrict.mpr ?_
  have he : K.domRestrict (ambient f) = fun x ↦ (f x).val :=
    funext fun x ↦ ambient_apply _ x.property
  rw [he]
  exact continuous_subtypeVal.comp hf

theorem subtype_fixed {f : K → K} (h : ∃ x ∈ K, ambient f x = x) :
    ∃ x : K, f x = x := by
  obtain ⟨x, hx, he⟩ := h
  exact ⟨⟨x, hx⟩, Subtype.ext ((ambient_apply _ hx).symm.trans he)⟩

/-- Every ambient fixed point criterion for continuous self-maps gives
the fixed-point property of the subspace. -/
theorem property_of_ambient (h : ∀ f : ℂ → ℂ, ContinuousOn f K → MapsTo f K K →
    ∃ x ∈ K, f x = x) : FixedPointProperty K :=
  ⟨fun f hf ↦ subtype_fixed (h _ (ambient_continuous hf) (ambient_maps f))⟩

end TopologyByExample.PlanarLipschitz
