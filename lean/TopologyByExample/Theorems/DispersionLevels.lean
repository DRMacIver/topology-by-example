/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableDispersionSet
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Building dispersion sets from countable real levels

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DispersionLevels

noncomputable section

variable {X : Type*} [TopologicalSpace X] {h : X → ℝ}

/-- A space has a countable dispersion set if a continuous real function on it has a dense
set of countable levels, and all but countably many levels are totally disconnected while
the others have countable dispersion sets. -/
theorem from_levels (hh : Continuous h) (hc : Dense {r | {x | h x = r}.Countable})
    {E : Set ℝ} (he : E.Countable)
    (ht : ∀ r ∉ E, IsTotallyDisconnected {x | h x = r})
    (hd : ∀ r ∈ E, HasCountableDispersionSet {x | h x = r}) :
    HasCountableDispersionSet X := by
  obtain ⟨D, hsub, hD, hden⟩ := hc.exists_countable_dense_subset
  choose B hB hb using fun r : E ↦
    @HasCountableDispersionSet.exists_set _ _ (hd r r.property)
  have : Countable E := he.to_subtype
  let A := (⋃ r ∈ D, {x | h x = r}) ∪ ⋃ r : E, Subtype.val '' B r
  have hA : A.Countable := (hD.biUnion fun r hr ↦ hsub hr).union
    (countable_iUnion fun r ↦ (hB r).image _)
  refine ⟨A, hA, ?_⟩
  intro S hs hS
  have same {x y : X} (hx : x ∈ S) (hy : y ∈ S) : ¬h x < h y := by
    intro hlt
    obtain ⟨r, hr, hxy⟩ := hden.exists_between hlt
    obtain ⟨z, hz, heq⟩ := (hS.image h hh.continuousOn).Icc_subset
      ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩ (Ioo_subset_Icc_self hxy)
    exact hs hz (.inl (mem_biUnion hr heq))
  intro x hx y hy
  have sub : S ⊆ {z | h z = h x} := fun _ hz ↦
    le_antisymm (not_lt.mp (same hx hz)) (not_lt.mp (same hz hx))
  by_cases he' : h x ∈ E
  · let r : E := ⟨h x, he'⟩
    let f : {z | h z = h x} → X := Subtype.val
    have pre : IsPreconnected (f ⁻¹' S) := by
      have hf : IsInducing f := IsInducing.subtypeVal
      rw [← hf.isPreconnected_image, image_preimage_eq_of_subset]
      · exact hS
      · exact fun z hz ↦ ⟨⟨z, sub hz⟩, rfl⟩
    have ha : f ⁻¹' S ⊆ (B r)ᶜ := fun z hz h ↦
      hs hz (.inr (mem_iUnion.mpr ⟨r, mem_image_of_mem Subtype.val h⟩))
    exact congrArg f (hb r _ ha pre (show (⟨x, sub hx⟩ : {z | h z = h x}) ∈ f ⁻¹' S from hx)
      (show (⟨y, sub hy⟩ : {z | h z = h x}) ∈ f ⁻¹' S from hy))
  · exact ht _ he' S sub hS hx hy

/-- In particular all levels may be totally disconnected, with a dense set
of countable levels. No separation assumption on the domain is needed. -/
theorem from_disconnected (hh : Continuous h) (hc : Dense {r | {x | h x = r}.Countable})
    (ht : ∀ r, IsTotallyDisconnected {x | h x = r}) : HasCountableDispersionSet X :=
  from_levels hh hc countable_empty (fun r _ ↦ ht r) (by simp)

end

end TopologyByExample.DispersionLevels
