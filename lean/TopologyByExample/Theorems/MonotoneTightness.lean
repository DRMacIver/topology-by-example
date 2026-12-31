/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneContractionLindelof
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableSpread

/-!
# Countable tightness from monotone normality and the countable chain condition

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MonotoneContraction

noncomputable section

variable {X : Type*} [TopologicalSpace X] [hn : MonotonicallyNormalSpace X]

/-- A closure point of a subspace with the countable chain condition
is already in the closure of some countable part of that subspace. -/
theorem closure_of_ccc (A : Set X) (x : X) (hx : x ∈ closure A)
    (hc : HasCountableChainCondition A) :
    ∃ B ⊆ A, B.Countable ∧ x ∈ closure B := by
  by_cases h : x ∈ A
  · exact ⟨{x}, singleton_subset_iff.mpr h, countable_singleton _, subset_closure rfl⟩
  obtain ⟨m, hm, cross⟩ := hn.operator
  let V : Set X := {x}ᶜ
  have ho : IsOpen V := isClosed_singleton.isOpen_compl
  have hy (y : A) : y.val ∈ V := fun he ↦ h ((show y.val = x from he) ▸ y.property)
  let W (y : A) := (Subtype.val : A → X) ⁻¹' m y.val V
  obtain ⟨S, hS, hd⟩ := countable_dense (W := W) hc fun y ↦
    (hm _ _ ho (hy y)).1.preimage continuous_subtypeVal
  refine ⟨Subtype.val '' S, image_subset_iff.mpr fun i _ ↦ i.property, hS.image _, ?_⟩
  by_contra hxB
  let U := (closure (Subtype.val '' S))ᶜ
  have hu : IsOpen U := isClosed_closure.isOpen_compl
  obtain ⟨hop, hxU⟩ := hm x U hu hxB
  obtain ⟨z, hz, hzA⟩ := mem_closure_iff.mp hx _ hop hxU
  let a : A := ⟨z, hzA⟩
  have ha : a ∈ closure (⋃ i ∈ S, W i) := hd a (hm _ _ ho (hy a)).2
  obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp ha _ (hop.preimage continuous_subtypeVal) hz
  obtain ⟨b, hb, hbw⟩ := mem_iUnion₂.mp hw'
  rcases cross _ _ hu hxB _ _ ho (hy b) ⟨w.val, hw, hbw⟩ with h' | h'
  · exact h' rfl
  · exact h' (subset_closure (mem_image_of_mem _ hb))

/-- Monotonically normal spaces with the countable chain condition
have countable tightness. -/
theorem countablyTight (hc : HasCountableChainCondition X) : CountablyTightSpace X := by
  have : HereditarilyLindelofSpace X := hereditarilyLindelof hc
  refine ⟨fun A x hx ↦ closure_of_ccc A x hx ?_⟩
  have : CountableSpread A := countableSpread_of_hereditarilyLindelof
  exact ccc_of_countableSpread

end

end TopologyByExample.MonotoneContraction
