/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofPartition
public import TopologyByExample.Theorems.TinyBundle057
import Mathlib.Tactic.TypeStar

/-!
# Strong paracompactness on open partitions

Star-finite open refinements can be put together independently on the
pieces of a disjoint open cover. Apply this to regular spaces which
are locally Lindelöf and para-Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem restrict_star_refinement {S : Set X} (hs : IsOpen S)
    (hp : StronglyParacompactSpace S) {U : Set (Set X)}
    (ho : ∀ u ∈ U, IsOpen u) (hu : ⋃₀ U = univ) :
    ∃ W : Set (Set X), (∀ w ∈ W, IsOpen w ∧ w ⊆ S ∧ ∃ u ∈ U, w ⊆ u) ∧
      S ⊆ ⋃₀ W ∧ ∀ w ∈ W, {v ∈ W | (v ∩ w).Nonempty}.Finite := by
  let f := (Subtype.val : S → X)
  have hU : ⋃₀ (Set.preimage f '' U) = univ := by
    rw [sUnion_image, ← preimage_sUnion, hu, preimage_univ]
  obtain ⟨V, hv, hf⟩ := hp.refineCover _ (by
    rintro _ ⟨u, h, rfl⟩
    exact (ho u h).preimage continuous_subtypeVal) hU
  refine ⟨Set.image f '' V 0, ?_, ?_, ?_⟩
  · rintro _ ⟨v, hv', rfl⟩
    obtain ⟨_, ⟨u, h, rfl⟩, he⟩ := (hv 0).refines _ hv'
    refine ⟨hs.isOpenMap_subtypeVal _ ((hv 0).isOpen _ hv'), ?_, u, h, image_subset_iff.mpr he⟩
    rintro _ ⟨x, -, rfl⟩
    exact x.property
  · intro x hx
    obtain ⟨v, hv', h⟩ := Refinements.member (hv 0).cover ⟨x, hx⟩
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hv', ⟨⟨x, hx⟩, h, rfl⟩⟩
  rintro _ ⟨v, hv', rfl⟩
  refine ((hf v hv').image (Set.image f)).subset ?_
  rintro _ ⟨⟨w, hw, rfl⟩, _, ⟨x, hx, rfl⟩, y, hy, he⟩
  exact ⟨w, ⟨hw, x, hx, (Subtype.ext he : y = x) ▸ hy⟩, rfl⟩

/-- Strong paracompactness passes from the pieces of an open partition to the space. -/
theorem StronglyParacompactSpace.of_open_partition {P : Set (Set X)} (hp : ⋃₀ P = univ)
    (hd : P.PairwiseDisjoint id) (hc : ∀ s ∈ P, IsOpen s ∧ StronglyParacompactSpace s) :
    StronglyParacompactSpace X := by
  constructor
  intro U ho hu
  choose W hw hcov hf using fun s : P ↦ restrict_star_refinement
    (hc _ s.property).1 (hc _ s.property).2 ho hu
  refine ⟨fun _ ↦ ⋃ s, W s, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · intro w h
    obtain ⟨s, hs⟩ := mem_iUnion.mp h
    exact (hw s w hs).1
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨s, hs, hx⟩ := Refinements.member hp x
    exact sUnion_mono (subset_iUnion W ⟨s, hs⟩) (hcov _ hx)
  · intro w h
    obtain ⟨s, hs⟩ := mem_iUnion.mp h
    exact (hw s w hs).2.2
  intro w h
  obtain ⟨s, hs⟩ := mem_iUnion.mp h
  refine (hf s w hs).subset ?_
  rintro v ⟨hv, x, hx, hy⟩
  obtain ⟨t, ht⟩ := mem_iUnion.mp hv
  have heq : t = s := Subtype.ext (by
    by_contra hn
    exact disjoint_left.mp (hd t.property s.property hn) ((hw t _ ht).2.1 hx)
      ((hw s _ hs).2.1 hy))
  exact ⟨heq ▸ ht, x, hx, hy⟩

/-- Local Lindelöfness and para-Lindelöfness give star-finite refinements under regularity. -/
theorem LocallyLindelofSpace.strong [LocallyLindelofSpace X] [ParaLindelofSpace X]
    [RegularSpace X] : StronglyParacompactSpace X := by
  obtain ⟨P, hp, hd, hc⟩ := clopen_partition (X := X)
  refine StronglyParacompactSpace.of_open_partition hp hd fun s hs ↦ ⟨(hc s hs).1.isOpen, ?_⟩
  have : LindelofSpace s := isLindelof_iff_lindelofSpace.mp (hc s hs).2
  exact SatV1.stronglyParacompactSpace_of_regular_lindelof

end TopologyByExample
