/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Moving countable sets and shrinking neighbourhoods

Countable dense homogeneity lets us move a countable set into any dense set.
We apply this to dispersion sets and separators, then to the boundaries of the
values of an operator on a countable base. The latter argument applies in
particular to closure in any coarser topology preserved by all homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CountableDenseHomogeneousSpace

variable {X : Type*} [TopologicalSpace X] [CountableDenseHomogeneousSpace X]
  [SecondCountableTopology X]

/-- A countable subset can be moved into any prescribed dense set. -/
theorem exists_image_subset {S D : Set X} (hS : S.Countable) (hD : Dense D) :
    ∃ e : X ≃ₜ X, e '' S ⊆ D := by
  obtain ⟨E, hED, hEc, hEd⟩ := hD.exists_countable_dense_subset
  obtain ⟨e, he⟩ := out (S ∪ E) E (hS.union hEc) (hEd.mono subset_union_right) hEc hEd
  exact ⟨e, (image_mono subset_union_left).trans (by rw [he]; exact hED)⟩

/-- Every dense set contains a countable dispersion set if one exists. -/
theorem exists_dispersion_subset [HasCountableDispersionSet X] {D : Set X} (hD : Dense D) :
    ∃ S ⊆ D, S.Countable ∧ IsTotallyDisconnected Sᶜ := by
  obtain ⟨S, hS, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
  obtain ⟨e, he⟩ := exists_image_subset hS hD
  refine ⟨e '' S, he, hS.image _, ?_⟩
  simpa only [e.image_eq_preimage_symm, preimage_compl] using
    e.isEmbedding.isTotallyDisconnected_image.mpr ht

/-- In particular, no set with empty interior contains a nondegenerate connected subset. -/
theorem totallyDisconnected_of_interior_eq_empty [HasCountableDispersionSet X] {A : Set X}
    (hA : interior A = ∅) : IsTotallyDisconnected A := by
  obtain ⟨S, hS, _, ht⟩ := exists_dispersion_subset (interior_eq_empty_iff_dense_compl.mp hA)
  exact fun t h ↦ ht t fun _ hx hs ↦ hS hs (h hx)

omit [SecondCountableTopology X] in
/-- Every dense set in a nontrivial biconnected CDH Polish space contains a
countable closed separator. -/
theorem exists_closedSeparator_subset [PolishSpace X] [Nontrivial X] [BiconnectedSpace X]
    {D : Set X} (hD : Dense D) : ∃ S ⊆ D, ClosedSeparator S ∧ S.Countable := by
  obtain ⟨S, ⟨hs, U, V, hu, hv, hd, hU, hV, heq⟩, hc⟩ :=
    exists_countable_closedSeparator_of_polishSpace_biconnected (X := X)
  obtain ⟨e, he⟩ := exists_image_subset hc hD
  refine ⟨e '' S, he, ⟨e.isClosedMap S hs, e '' U, e '' V, e.isOpenMap U hu,
    e.isOpenMap V hv,
    hd.image e.injective.injOn subset_union_left subset_union_right,
    hU.image _, hV.image _, ?_⟩, hc.image _⟩
  rw [← image_union, heq, e.image_eq_preimage_symm, e.image_eq_preimage_symm, preimage_compl]

/-- For a monotone closed-valued operator commuting with homeomorphisms, one can
shrink an open neighbourhood so its value lies inside the interior of the old value. -/
theorem exists_open_image_subset_interior [BaireSpace X] (F : Set X → Set X)
    (hm : Monotone F) (hc : ∀ U, IsClosed (F U))
    (he : ∀ (e : X ≃ₜ X) U, e '' F U = F (e '' U))
    {W : Set X} {x : X} (hw : W ∈ 𝓝 x) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ W ∧ F V ⊆ interior (F W) := by
  classical
  obtain ⟨B, hB, _, hb⟩ := exists_countable_basis X
  have := hB.to_subtype
  by_contra! hn
  let I := {U : B // x ∈ U.val ∧ U.val ⊆ W}
  choose p hp hbad using fun U : I ↦
    not_subset.mp (hn U.val.val (hb.isOpen U.val.property) U.property.1 U.property.2)
  have hd : Dense (⋂ U : B, (frontier (F U.val))ᶜ) :=
    dense_iInter_of_isOpen (fun _ ↦ isClosed_frontier.isOpen_compl)
      fun U ↦ interior_eq_empty_iff_dense_compl.mp (interior_frontier (hc U.val))
  obtain ⟨e, havoid⟩ := exists_image_subset (countable_range p) hd
  obtain ⟨A, hA, hxa, haw⟩ := hb.mem_nhds_iff.mp (e.isOpenMap.image_mem_nhds hw)
  obtain ⟨V, hV, hxv, hv⟩ := hb.mem_nhds_iff.mp
    (Filter.inter_mem hw
      (e.continuous.continuousAt.preimage_mem_nhds ((hb.isOpen hA).mem_nhds hxa)))
  let i : I := ⟨⟨V, hV⟩, hxv, fun _ h ↦ (hv h).1⟩
  have hmem : e (p i) ∈ F A := by
    apply hm (show e '' V ⊆ A from image_subset_iff.mpr fun _ h ↦ (hv h).2)
    rw [← he]
    exact mem_image_of_mem e (hp i)
  have hnot := mem_iInter.mp (havoid (mem_image_of_mem e (mem_range_self i))) ⟨A, hA⟩
  have hi : e (p i) ∈ interior (F A) := by
    by_contra h
    exact hnot ⟨subset_closure hmem, h⟩
  have hfin := interior_mono (hm haw) hi
  rw [← he, ← e.image_interior, e.injective.mem_set_image] at hfin
  exact hbad i hfin

end TopologyByExample.CountableDenseHomogeneousSpace
