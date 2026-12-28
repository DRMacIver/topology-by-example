/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements
import Mathlib.Tactic.TypeStar

/-!
# Shrinking over an open subspace

A neighbourhood shrinking criterion along the excluded closed set allows
an arbitrary open cover to be shrunk in two steps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A space is shrinking if the complement of a closed subset is shrinking and
the trace of each open set on the closed subset has a neighbourhood whose
closure is still in the open set. -/
theorem shrinkingSpace_of_compl (D : Set X) (hD : IsClosed D) [hs : ShrinkingSpace ↥Dᶜ]
    (h : ∀ U : Set X, IsOpen U → ∃ V : Set X, IsOpen V ∧ D ∩ U ⊆ V ∧ closure V ⊆ U) :
    ShrinkingSpace X := by
  classical
  constructor
  intro U ho hc
  choose! V hvo hv hvc using fun u hu ↦ h u (ho u hu)
  let O := ⋃ u ∈ U, V u
  have hd : D ⊆ O := by
    intro x hx
    obtain ⟨u, hu, hxu⟩ := Refinements.member hc x
    exact mem_iUnion₂.mpr ⟨u, hu, hv u hu ⟨hx, hxu⟩⟩
  obtain ⟨G, hgo, hg, hgc⟩ := h O (isOpen_biUnion fun u hu ↦ hvo u hu)
  have hdg : D ⊆ G := fun _ hx ↦ hg ⟨hx, hd hx⟩
  let i : ↥Dᶜ → X := Subtype.val
  let R := (fun u ↦ i ⁻¹' u) '' U
  have hr : ⋃₀ R = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨u, hu, hxu⟩ := Refinements.member hc (i x)
    exact mem_sUnion.mpr ⟨i ⁻¹' u, mem_image_of_mem _ hu, hxu⟩
  obtain ⟨W, hw, hwc⟩ := hs.shrink R (by
    rintro _ ⟨u, hu, rfl⟩
    exact (ho u hu).preimage continuous_subtypeVal) hr
  let T (u : Set X) := (closure G)ᶜ ∩ i '' W (i ⁻¹' u)
  refine ⟨fun u ↦ V u ∪ T u, fun u hu ↦ ?_, fun x ↦ ?_⟩
  · obtain ⟨hwo, hws⟩ := hw _ (show i ⁻¹' u ∈ R from mem_image_of_mem _ hu)
    refine ⟨(hvo u hu).union (isClosed_closure.isOpen_compl.inter
      (hD.isOpen_compl.isOpenEmbedding_subtypeVal.isOpenMap _ hwo)), ?_⟩
    rw [closure_union]
    refine union_subset (hvc u hu) ?_
    intro x hx
    have hT : T u ⊆ Gᶜ := fun _ hz hzg ↦ hz.1 (subset_closure hzg)
    have hG : x ∈ Gᶜ := closure_minimal hT hgo.isClosed_compl hx
    have hx' : x ∈ Dᶜ := fun hxd ↦ hG (hdg hxd)
    exact hws (show (⟨x, hx'⟩ : ↥Dᶜ) ∈ closure (W (i ⁻¹' u)) from
      closure_subtype.mpr (closure_mono inter_subset_right hx))
  · by_cases hx : x ∈ closure G
    · obtain ⟨u, hu, hxu⟩ := mem_iUnion₂.mp (hgc hx)
      exact ⟨u, hu, Or.inl hxu⟩
    have hx' : x ∈ Dᶜ := fun hxd ↦ hx (subset_closure (hdg hxd))
    obtain ⟨_, ⟨u, hu, rfl⟩, hxu⟩ := hwc ⟨x, hx'⟩
    exact ⟨u, hu, Or.inr ⟨hx, ⟨_, hxu, rfl⟩⟩⟩

end TopologyByExample
