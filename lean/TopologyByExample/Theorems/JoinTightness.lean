/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Countable o-tightness and open quotients

The comparison with countable tightness is the choice through a countable
witness used in the solution of the square problem. The open image lemma
lets the same obstruction pass to arbitrarily large joins.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.FrechetJoin

/-- Test closure of a union of open sets by a countable subfamily. -/
abbrev CountablyOTight (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (U : Set (Set X)) (x : X), (∀ V ∈ U, IsOpen V) → x ∈ closure (⋃₀ U) →
    ∃ B ⊆ U, B.Countable ∧ x ∈ closure (⋃₀ B)

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Countable tightness implies countable o-tightness. -/
theorem oTight_of_tight (h : CountablyTightSpace X) : CountablyOTight X := by
  intro U x _ hx
  obtain ⟨C, hC, hc, hcl⟩ := h.out _ _ hx
  choose V hv hm using fun c : C ↦ mem_sUnion.mp (hC c.property)
  have := hc.to_subtype
  refine ⟨range V, range_subset_iff.mpr hv, countable_range _, closure_mono ?_ hcl⟩
  exact fun y hy ↦ mem_sUnion.mpr ⟨_, mem_range_self (⟨y, hy⟩ : C), hm ⟨y, hy⟩⟩

/-- Countable o-tightness passes to continuous open images. -/
theorem CountablyOTight.image (h : CountablyOTight X) {f : X → Y}
    (hc : Continuous f) (ho : IsOpenMap f) (hs : Surjective f) : CountablyOTight Y := by
  intro U y hu hy
  obtain ⟨x, rfl⟩ := hs y
  let V (W : Set Y) := f ⁻¹' W
  have hx : x ∈ closure (⋃₀ (V '' U)) := by
    refine mem_closure_iff.mpr fun N hn hxn ↦ ?_
    obtain ⟨_, ⟨z, hz, rfl⟩, hw⟩ := mem_closure_iff.mp hy (f '' N) (ho N hn)
      (mem_image_of_mem f hxn)
    obtain ⟨W, hw, hz'⟩ := mem_sUnion.mp hw
    exact ⟨z, hz, mem_sUnion.mpr ⟨_, mem_image_of_mem V hw, hz'⟩⟩
  have hv : ∀ W ∈ V '' U, IsOpen W := by
    rintro _ ⟨W, hw, rfl⟩
    exact (hu W hw).preimage hc
  obtain ⟨B, hb, hcnt, hcl⟩ := h _ _ hv hx
  choose W hw he using fun b : B ↦ hb b.property
  have := hcnt.to_subtype
  refine ⟨range W, range_subset_iff.mpr hw, countable_range _,
    closure_mono ?_ (image_closure_subset_closure_image hc (mem_image_of_mem f hcl))⟩
  rintro _ ⟨z, hz, rfl⟩
  obtain ⟨A, ha, hz⟩ := mem_sUnion.mp hz
  refine mem_sUnion.mpr ⟨_, mem_range_self (f := W) ⟨A, ha⟩, ?_⟩
  change z ∈ V (W ⟨A, ha⟩)
  rwa [he]

end TopologyByExample.FrechetJoin
