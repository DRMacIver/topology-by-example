/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Summand
import all TopologyByExample.Slices.Dispersion.BridgeCover

/-!
# Adding an arbitrary disjoint summand

A π-base or a sequence of open refinements on each summand gives one on the sum
by taking images. A member of either family meets only members from its own side.
Local arc connectedness restricts to each open summand.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Sum Topology

namespace TopologyByExample.PilotSum

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private def combine {A B : Type*} (V : Set (Set A)) (W : Set (Set B)) :
    Set (Set (A ⊕ B)) :=
  (image inl '' V) ∪ (image inr '' W)

private theorem pi_of_open {i : X → Y} (hi : IsOpenEmbedding i)
    (h : CountablePiWeight Y) : CountablePiWeight X := by
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := h.out
  let C := {V ∈ B | V ⊆ range i}
  have hC : C.Countable := hc.mono (sep_subset _ _)
  refine ⟨_, ⟨?_, ?_⟩, hC.image (preimage i)⟩
  · rintro _ ⟨V, ⟨hv, hs⟩, rfl⟩
    obtain ⟨z, hz⟩ := (ho V hv).2
    obtain ⟨x, rfl⟩ := hs hz
    exact ⟨(ho V hv).1.preimage hi.continuous, x, hz⟩
  · intro U hu hn
    obtain ⟨V, hv, hs⟩ := hr _ (hi.isOpenMap _ hu) (hn.image i)
    exact ⟨_, mem_image_of_mem _ (show V ∈ C from ⟨hv, hs.trans (image_subset_range _ _)⟩),
      fun x hx ↦ hi.injective.mem_set_image.mp (hs hx)⟩

/-- A summand with a countable π-base preserves the countable π-weight sign. -/
theorem pi_add (h : CountablePiWeight Y) :
    CountablePiWeight (X ⊕ Y) ↔ CountablePiWeight X := by
  refine ⟨pi_of_open IsOpenEmbedding.inl, fun k ↦ ?_⟩
  obtain ⟨V, ⟨ho, hr⟩, hc⟩ := k.out
  obtain ⟨W, ⟨ho', hr'⟩, hc'⟩ := h.out
  refine ⟨combine V W, ⟨?_, ?_⟩, (hc.image _).union (hc'.image _)⟩
  · rintro _ (⟨v, hv, rfl⟩ | ⟨w, hw, rfl⟩)
    · exact ⟨IsOpenEmbedding.inl.isOpenMap _ (ho v hv).1, (ho v hv).2.image inl⟩
    · exact ⟨IsOpenEmbedding.inr.isOpenMap _ (ho' w hw).1, (ho' w hw).2.image inr⟩
  · rintro U hu ⟨x | y, hx⟩
    · obtain ⟨v, hv, hs⟩ := hr _ (hu.preimage continuous_inl) ⟨x, hx⟩
      exact ⟨_, Or.inl (mem_image_of_mem _ hv), image_subset_iff.mpr hs⟩
    · obtain ⟨w, hw, hs⟩ := hr' _ (hu.preimage continuous_inr) ⟨y, hx⟩
      exact ⟨_, Or.inr (mem_image_of_mem _ hw), image_subset_iff.mpr hs⟩

private theorem refine_sum {P : (ℕ → Set (Set X)) → Prop} {Q : (ℕ → Set (Set Y)) → Prop}
    {R : (ℕ → Set (Set (X ⊕ Y))) → Prop} (hX : CoverRefinable X P)
    (hY : CoverRefinable Y Q)
    (he : ∀ V W, P V → Q W → R (fun n ↦ combine (V n) (W n))) : CoverRefinable (X ⊕ Y) R := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := hX.refineCover (preimage inl '' U)
    (by rintro _ ⟨u, hu, rfl⟩; exact (ho u hu).preimage continuous_inl)
    (by rw [sUnion_image, ← preimage_sUnion, hc, preimage_univ])
  obtain ⟨W, hw, hq⟩ := hY.refineCover (preimage inr '' U)
    (by rintro _ ⟨u, hu, rfl⟩; exact (ho u hu).preimage continuous_inr)
    (by rw [sUnion_image, ← preimage_sUnion, hc, preimage_univ])
  refine ⟨_, fun n ↦ ⟨?_, ?_, ?_⟩, he V W hp hq⟩
  · rintro _ (⟨v, hmem, rfl⟩ | ⟨w, hmem, rfl⟩)
    · exact IsOpenEmbedding.inl.isOpenMap _ ((hv n).isOpen v hmem)
    · exact IsOpenEmbedding.inr.isOpenMap _ ((hw n).isOpen w hmem)
  · refine eq_univ_of_forall fun z ↦ mem_sUnion.mpr ?_
    cases z with
    | inl x =>
      obtain ⟨v, hmem, hx⟩ := Refinements.member (hv n).cover x
      exact ⟨_, Or.inl (mem_image_of_mem _ hmem), mem_image_of_mem _ hx⟩
    | inr y =>
      obtain ⟨w, hmem, hy⟩ := Refinements.member (hw n).cover y
      exact ⟨_, Or.inr (mem_image_of_mem _ hmem), mem_image_of_mem _ hy⟩
  · rintro _ (⟨v, hmem, rfl⟩ | ⟨w, hmem, rfl⟩)
    · obtain ⟨_, ⟨u, hu, rfl⟩, hs⟩ := (hv n).refines v hmem
      exact ⟨u, hu, image_subset_iff.mpr hs⟩
    · obtain ⟨_, ⟨u, hu, rfl⟩, hs⟩ := (hw n).refines w hmem
      exact ⟨u, hu, image_subset_iff.mpr hs⟩

/-- A subparacompact summand preserves the subparacompactness sign. -/
theorem subpara_add (x : X) (h : SubparacompactSpace Y) :
    SubparacompactSpace (X ⊕ Y) ↔ SubparacompactSpace X := by
  constructor
  · exact PilotBridge.restrict_subpara (r := Sum.elim id fun _ : Y ↦ x) continuous_inl
      (continuous_sum_dom.mpr ⟨continuous_id, continuous_const (y := x)⟩) (fun _ ↦ rfl)
  intro k
  refine refine_sum k h fun V W hv hw z ↦ ?_
  cases z with
  | inl u =>
    obtain ⟨n, hn⟩ := hv u
    refine ⟨n, (hn.image (image inl)).anti ?_⟩
    rintro _ ⟨(⟨v, hmem, rfl⟩ | ⟨w, _, rfl⟩), hy⟩
    · exact ⟨v, ⟨hmem, inl_injective.mem_set_image.mp hy⟩, rfl⟩
    obtain ⟨_, _, he⟩ := hy
    cases he
  | inr y =>
    obtain ⟨n, hn⟩ := hw y
    refine ⟨n, (hn.image (image inr)).anti ?_⟩
    rintro _ ⟨(⟨v, _, rfl⟩ | ⟨w, hmem, rfl⟩), hy⟩
    · obtain ⟨_, _, he⟩ := hy
      cases he
    exact ⟨w, ⟨hmem, inr_injective.mem_set_image.mp hy⟩, rfl⟩

/-- A strongly paracompact summand preserves the strong paracompactness sign. -/
theorem strong_add (x : X) (h : StronglyParacompactSpace Y) :
    StronglyParacompactSpace (X ⊕ Y) ↔ StronglyParacompactSpace X := by
  constructor
  · exact PilotBridge.restrict_strong (r := Sum.elim id fun _ : Y ↦ x) continuous_inl
      (continuous_sum_dom.mpr ⟨continuous_id, continuous_const (y := x)⟩) (fun _ ↦ rfl)
  intro k
  refine refine_sum k h fun V W hv hw ↦ ?_
  rintro _ (⟨v, hmem, rfl⟩ | ⟨w, hmem, rfl⟩)
  · refine ((hv v hmem).image (image inl)).subset ?_
    rintro _ ⟨(⟨v', hv', rfl⟩ | ⟨w', _, rfl⟩), _, hy, z, hz, rfl⟩
    · exact ⟨v', ⟨hv', z, inl_injective.mem_set_image.mp hy, hz⟩, rfl⟩
    obtain ⟨_, _, he⟩ := hy
    cases he
  · refine ((hw w hmem).image (image inr)).subset ?_
    rintro _ ⟨(⟨v', _, rfl⟩ | ⟨w', hw', rfl⟩), _, hy, z, hz, rfl⟩
    · obtain ⟨_, _, he⟩ := hy
      cases he
    exact ⟨w', ⟨hw', z, inr_injective.mem_set_image.mp hy, hz⟩, rfl⟩

/-- The open first summand inherits local arc connectedness. -/
theorem local_of_add (h : LocallyArcConnectedSpace (X ⊕ Y)) : LocallyArcConnectedSpace X := by
  refine ⟨fun x U hu hx ↦ ?_⟩
  obtain ⟨V, hv, hmem, hs, ha⟩ := h.exists_open (inl x) (inl '' U)
    (IsOpenEmbedding.inl.isOpenMap _ hu) (mem_image_of_mem _ hx)
  have he : inl '' (inl ⁻¹' V) = V :=
    image_preimage_eq_of_subset (hs.trans (image_subset_range _ _))
  let e := (IsOpenEmbedding.inl.isEmbedding.homeomorphImage _).trans (Homeomorph.setCongr he)
  exact ⟨_, hv.preimage continuous_inl, hmem, fun _ hy ↦ inl_injective.mem_set_image.mp (hs hy),
    (Homeomorph.arcConnectedSpace_iff e).mpr ha⟩

end TopologyByExample.PilotSum
