/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.Bula.Sections
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Nested open sections for the interval lifting problem

Following the splitting step in Gutev and Valov, *Open maps having the Bula property*,
Corollary 5.4, each open set meeting every fiber contains two more such open sets
with disjoint closures contained in their parent.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace Function
namespace TopologyByExample.OpenProblems.Solutions.Bula

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

private theorem shrink_onto [MetrizableSpace X] [MetrizableSpace Y]
    (hf : Continuous f) (ho : IsOpenMap f) {U : Set X} (hU : IsOpen U) (hs : f '' U = univ) :
    ∃ V : Set X, IsOpen V ∧ f '' V = univ ∧ closure V ⊆ U := by
  classical
  let _ := metrizableSpaceMetric X
  let _ := metrizableSpaceMetric Y
  have ex (y : Y) : ∃ W : Set X, IsOpen W ∧ closure W ⊆ U ∧ y ∈ f '' W := by
    obtain ⟨x,hx,hxy⟩ := hs ▸ mem_univ y
    obtain ⟨W,ho,hxW,hWU⟩ := normal_exists_closure_subset
      (isClosed_singleton (x := x)) hU (singleton_subset_iff.mpr hx)
    exact ⟨W, ho, hWU, x, hxW (mem_singleton x), hxy⟩
  choose W hWo hWU hyW using ex
  have hcov : (⋃ y, f '' W y) = univ := eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨y, hyW y⟩
  obtain ⟨O,hOo,hOc,hOf,hOs⟩ := precise_refinement (fun y ↦ f '' W y) (fun y ↦ ho _ (hWo y)) hcov
  obtain ⟨C,hCc,hCl,hCs⟩ := exists_iUnion_eq_closed_subset hOo hOf.point_finite hOc
  let K := ⋃ y, f ⁻¹' C y ∩ closure (W y)
  have hK : IsClosed K := ((hOf.preimage_continuous hf).subset
    (fun i ↦ inter_subset_left.trans (preimage_mono (hCs i)))).isClosed_iUnion
    fun i ↦ ((hCl i).preimage hf).inter isClosed_closure
  have hKU : K ⊆ U := iUnion_subset fun i ↦ inter_subset_right.trans (hWU i)
  obtain ⟨V,hV,hKV,hVU⟩ := normal_exists_closure_subset hK hU hKU
  refine ⟨V,hV,eq_univ_of_forall fun y ↦ ?_,hVU⟩
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hCc ▸ mem_univ y)
  obtain ⟨x,hx,hxy⟩ := hOs i (hCs i hi)
  exact ⟨x,hKV (mem_iUnion.mpr ⟨i, show f x ∈ C i from hxy.symm ▸ hi, subset_closure hx⟩),hxy⟩

/-- An open set meeting every fiber contains two open sets meeting every fiber whose
closures are disjoint and contained in the given open set. -/
theorem split_open_onto [MetrizableSpace X] [MetrizableSpace Y] (hC : Opit2Ch57To70.IsCSpace Y)
    (hf : Continuous f) (ho : IsOpenMap f) (hc : CrowdedFibers f)
    {U : Set X} (hU : IsOpen U) (hs : f '' U = univ) :
    ∃ V : Bool → Set X, (∀ b, IsOpen (V b) ∧ f '' V b = univ ∧ closure (V b) ⊆ U) ∧
      Disjoint (closure (V false)) (closure (V true)) := by
  classical
  let r (x : U) := f x.val
  have hop : IsOpenMap ((↑) : U → X) := hU.isOpenMap_subtypeVal
  have hr : Surjective r := by
    intro y
    obtain ⟨x,hx,hxy⟩ := hs ▸ mem_univ y
    exact ⟨⟨x,hx⟩,hxy⟩
  have hcr : CrowdedFibers r := by
    intro x W hW hx
    obtain ⟨z,⟨a,ha,rfl⟩,he,hne⟩ := hc x.val _ (hop _ hW) ⟨x,hx,rfl⟩
    exact ⟨a,ha,he,fun h ↦ hne (congrArg Subtype.val h)⟩
  obtain ⟨A,B,hA,hB,hdis,hAf,hBf⟩ := sections hC (hf.comp continuous_subtypeVal)
    (ho.comp hop) hr hcr
  let _ := metrizableSpaceMetric X
  obtain ⟨P,Q,hP,hQ,hAP,hBQ,hPQ⟩ := normal_separation hA hB hdis
  have step (D K : Set U) (hD : IsOpen D) (hKD : K ⊆ D) (hKf : r '' K = univ) :
      ∃ V : Set X, IsOpen V ∧ f '' V = univ ∧ closure V ⊆ Subtype.val '' D := by
    apply shrink_onto hf ho (hop _ hD)
    apply eq_univ_of_forall
    intro y
    obtain ⟨x,hx,hxy⟩ := hKf ▸ mem_univ y
    exact ⟨_,⟨x,hKD hx,rfl⟩,hxy⟩
  obtain ⟨V,hV,hVf,hVP⟩ := step P A hP hAP hAf
  obtain ⟨W,hW,hWf,hWQ⟩ := step Q B hQ hBQ hBf
  refine ⟨fun b ↦ cond b W V, ?_, ?_⟩
  · intro b
    cases b
    · exact ⟨hV,hVf,hVP.trans (by rintro _ ⟨x,_,rfl⟩; exact x.property)⟩
    · exact ⟨hW,hWf,hWQ.trans (by rintro _ ⟨x,_,rfl⟩; exact x.property)⟩
  · exact (disjoint_image_of_injective Subtype.val_injective hPQ).mono hVP hWQ

end TopologyByExample.OpenProblems.Solutions.Bula
