/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Testing the α-properties on closed separable subspaces

A failure of any of the five α-properties is witnessed by a countable set.
Passing to its closure allows one to use assumptions inherited by closed
subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.Alpha

variable {Y : Type*} [TopologicalSpace Y] {k : Kind}

/-- To test any of the five properties it suffices to test the closures
of countable sets, and hence all closed separable subspaces. -/
theorem closed_separable_iff :
    Space k Y ↔ ∀ C : Set Y, IsClosed C → SeparableSpace C → Space k C := by
  refine ⟨fun _ _ _ _ ↦ of_embedding IsEmbedding.subtypeVal, fun h ↦ ⟨?_⟩⟩
  intro y s hs hd
  let D := insert y (⋃ n, s n)
  have hD : D.Countable := (countable_iUnion fun n ↦ (hs n).1).insert y
  let C := closure D
  have := hD.to_subtype
  have hC : Space k C := h C isClosed_closure
    ((denseRange_inclusion_iff (subset_closure (s := D))).mpr Subset.rfl).separableSpace'
  let f : C → Y := Subtype.val
  have hf : IsEmbedding f := IsEmbedding.subtypeVal
  have hi := hf.injective
  let v (n : ℕ) := f ⁻¹' s n
  have he (n : ℕ) : f '' v n = s n := image_preimage_eq_of_subset fun z hz ↦
    ⟨⟨z, subset_closure (mem_insert_of_mem _ (mem_iUnion.mpr ⟨n, hz⟩))⟩, rfl⟩
  let p : C := ⟨y, subset_closure (mem_insert _ _)⟩
  have hv (n) : (v n).Countable ∧ (v n).Infinite ∧ Converges p (v n) := by
    refine ⟨(hs n).1.preimage hi, .of_image f (by rw [he]; exact (hs n).2.1), ?_⟩
    intro U hu
    rw [hf.isInducing.nhds_eq_comap] at hu
    obtain ⟨W, hw, hwu⟩ := mem_comap.mp hu
    exact (((hs n).2.2 _ hw).preimage hi.injOn).subset fun z hz ↦
      ⟨hz.1, fun h' ↦ hz.2 (hwu h')⟩
  obtain ⟨A, ha, hc, hin, ht, hk⟩ := hC.out p v hv (fun e _ _ hij ↦
    disjoint_left.mpr fun _ h₁ h₂ ↦ disjoint_left.mp (hd e hij) h₁ h₂)
  refine ⟨f '' A, ?_, hc.image f, hin.image hi.injOn, ?_, ?_⟩
  · simpa only [image_iUnion, he] using image_mono (f := f) ha
  · intro U hu
    refine ((ht _ (hf.continuous.continuousAt.preimage_mem_nhds hu)).image f).subset ?_
    rintro _ ⟨⟨z, hz, rfl⟩, hn⟩
    exact ⟨z, ⟨hz, hn⟩, rfl⟩
  have h' : Captures (fun n ↦ f '' v n) (f '' A) k := by
    cases k <;> simpa only [Captures, ← image_sdiff hi, ← image_inter hi,
      finite_image_iff hi.injOn, infinite_image_iff hi.injOn, image_nonempty] using hk
  simpa only [he] using h'

end TopologyByExample.Alpha
