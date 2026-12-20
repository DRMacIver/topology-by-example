/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Factors
import all TopologyByExample.Slices.Dispersion.BridgeCover

/-!
# Adding a disjoint isolated point

Extend a π-base or an open refinement on the first summand by the singleton second
summand. This preserves star-finiteness and the order of the refinement at each old
point. Local arc connectedness restricts to the open first summand.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Sum Topology

namespace TopologyByExample.PilotSum

variable {X : Type} [TopologicalSpace X]

private def addPoint {A : Type} (V : Set (Set A)) : Set (Set (A ⊕ Unit)) :=
  insert {inr ()} (image inl '' V)

private theorem open_point : IsOpen ({inr ()} : Set (X ⊕ Unit)) := by
  simpa only [image_singleton] using
    (IsOpenEmbedding.inr (X := X)).isOpenMap _ (isOpen_discrete ({()} : Set Unit))

/-- Adding the isolated point neither raises nor lowers countable π-weight. -/
theorem pi_iff : CountablePiWeight (X ⊕ Unit) ↔ CountablePiWeight X := by
  constructor
  · intro h
    obtain ⟨B, ⟨ho, hr⟩, hc⟩ := h.out
    let C := {V ∈ B | V ⊆ range inl}
    have hC : C.Countable := hc.mono (sep_subset _ _)
    refine ⟨_, ⟨?_, ?_⟩, hC.image (preimage inl)⟩
    · rintro _ ⟨V, ⟨hv, hs⟩, rfl⟩
      obtain ⟨z, hz⟩ := (ho V hv).2
      obtain ⟨x, rfl⟩ := hs hz
      exact ⟨(ho V hv).1.preimage continuous_inl, x, hz⟩
    · intro U hu hn
      obtain ⟨V, hv, hs⟩ := hr _ (IsOpenEmbedding.inl.isOpenMap _ hu) (hn.image inl)
      exact ⟨_, mem_image_of_mem _ (show V ∈ C from ⟨hv, hs.trans (image_subset_range _ _)⟩),
        fun x hx ↦ inl_injective.mem_set_image.mp (hs hx)⟩
  intro h
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := h.out
  refine ⟨addPoint B, ⟨?_, ?_⟩, (hc.image _).insert _⟩
  · rintro _ (rfl | ⟨V, hv, rfl⟩)
    · exact ⟨open_point, singleton_nonempty _⟩
    · exact ⟨IsOpenEmbedding.inl.isOpenMap _ (ho V hv).1, (ho V hv).2.image inl⟩
  · rintro U hu ⟨x | ⟨⟩, hx⟩
    · obtain ⟨V, hv, hs⟩ := hr _ (hu.preimage continuous_inl) ⟨x, hx⟩
      exact ⟨_, Or.inr (mem_image_of_mem _ hv), image_subset_iff.mpr hs⟩
    · exact ⟨_, Or.inl rfl, singleton_subset_iff.mpr hx⟩

private theorem extend_refinement {P : (ℕ → Set (Set X)) → Prop}
    {Q : (ℕ → Set (Set (X ⊕ Unit))) → Prop} (h : CoverRefinable X P)
    (he : ∀ V, P V → Q (fun n ↦ addPoint (V n))) : CoverRefinable (X ⊕ Unit) Q := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hp⟩ := h.refineCover (preimage inl '' U)
    (by rintro _ ⟨u, hu, rfl⟩; exact (ho u hu).preimage continuous_inl)
    (by rw [sUnion_image, ← preimage_sUnion, hc, preimage_univ])
  refine ⟨_, fun n ↦ ⟨?_, ?_, ?_⟩, he V hp⟩
  · rintro _ (rfl | ⟨v, hmem, rfl⟩)
    · exact open_point
    exact IsOpenEmbedding.inl.isOpenMap _ ((hv n).isOpen v hmem)
  · refine eq_univ_of_forall fun z ↦ mem_sUnion.mpr ?_
    cases z with
    | inl x =>
      obtain ⟨v, hmem, hx⟩ := Refinements.member (hv n).cover x
      exact ⟨_, Or.inr (mem_image_of_mem _ hmem), mem_image_of_mem _ hx⟩
    | inr y => exact ⟨_, Or.inl rfl, rfl⟩
  · rintro _ (rfl | ⟨v, hmem, rfl⟩)
    · obtain ⟨u, hu, hx⟩ := Refinements.member hc (inr ())
      exact ⟨u, hu, singleton_subset_iff.mpr hx⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hs⟩ := (hv n).refines v hmem
    exact ⟨u, hu, image_subset_iff.mpr hs⟩

/-- A disjoint isolated point preserves and reflects subparacompactness. -/
theorem subpara_iff (x : X) :
    SubparacompactSpace (X ⊕ Unit) ↔ SubparacompactSpace X := by
  constructor
  · exact PilotBridge.restrict_subpara (r := Sum.elim id fun _ : Unit ↦ x)
      continuous_inl
      (continuous_sum_dom.mpr ⟨continuous_id, continuous_const (y := x)⟩) (fun _ ↦ rfl)
  intro h
  refine extend_refinement h fun V hv z ↦ ?_
  cases z with
  | inl y =>
    obtain ⟨n, hn⟩ := hv y
    refine ⟨n, (hn.image (image inl)).anti ?_⟩
    rintro _ ⟨(rfl | ⟨v, hmem, rfl⟩), hy⟩
    · exact Sum.inl_ne_inr hy |>.elim
    exact ⟨v, ⟨hmem, inl_injective.mem_set_image.mp hy⟩, rfl⟩
  | inr y =>
    refine ⟨0, (subsingleton_singleton (a := ({inr ()} : Set (X ⊕ Unit)))).anti ?_⟩
    rintro _ ⟨(rfl | ⟨v, _, rfl⟩), hy⟩
    · exact rfl
    obtain ⟨w, _, he⟩ := hy
    cases he

/-- A disjoint isolated point preserves and reflects strong paracompactness. -/
theorem strong_iff (x : X) :
    StronglyParacompactSpace (X ⊕ Unit) ↔ StronglyParacompactSpace X := by
  constructor
  · exact PilotBridge.restrict_strong (r := Sum.elim id fun _ : Unit ↦ x)
      continuous_inl
      (continuous_sum_dom.mpr ⟨continuous_id, continuous_const (y := x)⟩) (fun _ ↦ rfl)
  intro h
  refine extend_refinement h fun V hv ↦ ?_
  rintro _ (rfl | ⟨v, hmem, rfl⟩)
  · refine (finite_singleton ({inr ()} : Set (X ⊕ Unit))).subset ?_
    rintro _ ⟨(rfl | ⟨w, _, rfl⟩), y, hy, rfl⟩
    · exact rfl
    obtain ⟨z, _, he⟩ := hy
    cases he
  · refine (((hv v hmem).image (image inl)).insert {inr ()}).subset ?_
    rintro _ ⟨(rfl | ⟨w, hw, rfl⟩), y, hy, hy'⟩
    · exact Or.inl rfl
    obtain ⟨z, hz, rfl⟩ := hy
    exact Or.inr ⟨w, ⟨hw, z, hz, inl_injective.mem_set_image.mp hy'⟩, rfl⟩

/-- Local arc connectedness would restrict to the entire first summand. -/
theorem local_of_sum (h : LocallyArcConnectedSpace (X ⊕ Unit)) :
    LocallyArcConnectedSpace X := by
  refine ⟨fun x U hu hx ↦ ?_⟩
  obtain ⟨V, hv, hmem, hs, ha⟩ := h.exists_open (inl x) (inl '' U)
    (IsOpenEmbedding.inl.isOpenMap _ hu) (mem_image_of_mem _ hx)
  have he : inl '' (inl ⁻¹' V) = V :=
    image_preimage_eq_of_subset (hs.trans (image_subset_range _ _))
  let e := (IsOpenEmbedding.inl.isEmbedding.homeomorphImage _).trans (Homeomorph.setCongr he)
  exact ⟨_, hv.preimage continuous_inl, hmem, fun _ hy ↦ inl_injective.mem_set_image.mp (hs hy),
    (Homeomorph.arcConnectedSpace_iff e).mpr ha⟩

end TopologyByExample.PilotSum
