/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MappingCylinder
public import TopologyByExample.Theorems.CountableDispersionSet
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.SetTheory.Cardinal.Basic

/-!
# Dispersion sets in mapping cylinders

A dispersion set must meet each generating interval above height
zero. It has at least as many points as there are labels, even
when every label gives the same point at height zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.IsMappingCylinder

variable {K X : Type*} [TopologicalSpace K] [TopologicalSpace X]
  {q : I × K → X}

/-- Each label must occur at positive height in every set whose
complement is totally disconnected. -/
theorem exists_mem_of_isTotallyDisconnected_compl (h : IsMappingCylinder q)
    {D : Set X} (hd : IsTotallyDisconnected Dᶜ) (s : K) :
    ∃ t : I, 0 < t ∧ q (t, s) ∈ D := by
  let f (t : I) := q (t, s)
  have hf : Continuous f := h.quotient.continuous.comp (continuous_id.prodMk continuous_const)
  by_contra! hn
  have hs : f '' Ioi 0 ⊆ Dᶜ := image_subset_iff.mpr fun t ht ↦ hn t ht
  obtain ⟨t, ht, ht'⟩ := exists_between (zero_lt_one : (0 : I) < 1)
  have he := hd _ hs (isPreconnected_Ioi.image f hf.continuousOn)
    (mem_image_of_mem f ht)
    (mem_image_of_mem f (show (1 : I) ∈ Ioi 0 from zero_lt_one))
  exact ht'.ne (congrArg Prod.fst (h.unique (t, s) (1, s) ht.ne' he))

/-- Every dispersion set maps onto the label space. -/
theorem exists_surjection_dispersion_set (h : IsMappingCylinder q)
    {D : Set X} (hd : IsTotallyDisconnected Dᶜ) : ∃ f : D → K, Surjective f := by
  let g (x : X) := surjInv h.quotient.surjective x
  refine ⟨fun x ↦ (g x.val).2, fun s ↦ ?_⟩
  obtain ⟨t, ht, hx⟩ := h.exists_mem_of_isTotallyDisconnected_compl hd s
  refine ⟨⟨q (t, s), hx⟩, ?_⟩
  have he : (t, s) = g (q (t, s)) :=
    h.unique _ _ ht.ne' (surjInv_eq h.quotient.surjective _).symm
  exact congrArg Prod.snd he.symm

/-- Uncountably many labels preclude a countable dispersion set. -/
theorem not_hasCountableDispersionSet [Uncountable K] (h : IsMappingCylinder q) :
    ¬HasCountableDispersionSet X := by
  rintro ⟨D, hD, hd⟩
  have := hD.to_subtype
  obtain ⟨f, hf⟩ := h.exists_surjection_dispersion_set hd
  exact not_countable (α := K) hf.countable


/-- A cylinder labelled by an infinite binary cube has no
countable dispersion set, regardless of the base identifications. -/
theorem not_hasCountableDispersionSet_cube {J : Type} [Infinite J] {r : I × (J → Bool) → X}
    (h : IsMappingCylinder r) : ¬HasCountableDispersionSet X := by
  have : Uncountable (J → Bool) := Cardinal.aleph0_lt_mk_iff.mp (by
    simpa using (Cardinal.aleph0_le_mk J).trans_lt (Cardinal.cantor _))
  exact h.not_hasCountableDispersionSet

end TopologyByExample.IsMappingCylinder
