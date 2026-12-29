/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.LocalCountabilityMaps
public import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.Paracompactness
import Mathlib.Topology.LocalAtTarget

/-!
# Networks on closed extensions

Adjoin the singleton of the new point to a network. Since the old space
is closed, a compact set restricts to a compact set there, so the same
construction works for k-networks. Each locally finite layer stays locally
finite. Applying the construction to a neighbourhood and the new point
gives the two local countability transfers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ClosedExtension

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private def extended (i : X → Y) (p : Y) (N : Set (Set X)) : Set (Set Y) :=
  insert {p} (Set.image i '' N)

private theorem extended_network {i : X → Y} (hi : Continuous i)
    {p : Y} (hp : insert p (range i) = univ)
    {N : Set (Set X)} (hn : Cardinals.IsNetwork N) :
    Cardinals.IsNetwork (extended i p N) := by
  intro y U ho hy
  rcases hp.symm.subset (mem_univ y) with rfl | ⟨x, rfl⟩
  · exact ⟨_, Or.inl rfl, rfl, singleton_subset_iff.mpr hy⟩
  obtain ⟨V, hv, hx, hs⟩ := hn x _ (ho.preimage hi) hy
  exact ⟨_, Or.inr (mem_image_of_mem _ hv), mem_image_of_mem _ hx, image_subset_iff.mpr hs⟩

private theorem extended_kNetwork {i : X → Y} (hi : IsClosedEmbedding i)
    {p : Y} (hp : insert p (range i) = univ)
    {N : Set (Set X)} (hn : IsKNetwork N) : IsKNetwork (extended i p N) := by
  intro K hk U ho hs
  obtain ⟨F, hf, hfin, hcov, hu⟩ := hn _ (hi.isCompact_preimage hk) _
    (ho.preimage hi.continuous) (preimage_mono hs)
  refine ⟨{V ∈ extended i p F | V ⊆ U}, fun V hv ↦ ?_,
    ((hfin.image (Set.image i)).insert {p}).sep _, ?_, sUnion_subset fun _ h ↦ h.2⟩
  · exact insert_subset_insert (image_mono hf) hv.1
  intro y hy
  rcases hp.symm.subset (mem_univ y) with rfl | ⟨x, rfl⟩
  · exact mem_sUnion.mpr ⟨_, ⟨Or.inl rfl, singleton_subset_iff.mpr (hs hy)⟩, rfl⟩
  obtain ⟨V, hv, hx⟩ := mem_sUnion.mp (hcov (show x ∈ i ⁻¹' K from hy))
  refine mem_sUnion.mpr ⟨i '' V, ⟨Or.inr (mem_image_of_mem _ hv), ?_⟩, mem_image_of_mem _ hx⟩
  exact image_subset_iff.mpr ((subset_sUnion_of_mem hv).trans hu)

private theorem extended_locallyFinite {B : Set (Set X)}
    (hf : LocallyFinite fun b : B ↦ b.val) :
    LocallyFinite fun b : extended some point B ↦ b.val := by
  refine locallyFinite_subtype_iff.mpr fun z ↦ ?_
  cases z with
  | point =>
    refine ⟨_, isOpen_singleton_point.mem_nhds rfl, (finite_singleton {point}).subset ?_⟩
    rintro V ⟨rfl | ⟨W, _, rfl⟩, h⟩
    · exact rfl
    obtain ⟨_, ⟨x, _, rfl⟩, hx⟩ := h
    exact (some_ne_point x hx).elim
  | coe x =>
    obtain ⟨U, hu, hfin⟩ := locallyFinite_subtype_iff.mp hf x
    refine ⟨insert point (some '' U), mem_nhds_some.mpr ⟨by simpa using hu, mem_insert _ _⟩,
      ((hfin.image (Set.image some)).insert {point}).subset ?_⟩
    rintro V ⟨rfl | ⟨W, hw, rfl⟩, h⟩
    · exact Or.inl rfl
    obtain ⟨_, ⟨y, hy, rfl⟩, hy'⟩ := h
    have hym : y ∈ some ⁻¹' insert point (some '' U) := hy'
    exact Or.inr ⟨W, ⟨hw, y, hy, by simpa using hym⟩, rfl⟩

omit [TopologicalSpace X] in
private theorem extended_iUnion (B : ℕ → Set (Set X)) :
    (⋃ n, extended some point (B n)) = extended some point (⋃ n, B n) := by
  simp only [extended, image_iUnion, iUnion_insert_eq_range_union_iUnion, range_const,
    singleton_union]

/-- A σ-locally finite network is preserved and reflected by the closed extension. -/
theorem sigmaLocallyFiniteNetwork_iff :
    SigmaLocallyFiniteNetwork (ClosedExtension X) ↔ SigmaLocallyFiniteNetwork X := by
  refine ⟨fun _ ↦ SigmaLocallyFiniteNetwork.of_isInducing isEmbedding_some.isInducing, ?_⟩
  rintro ⟨B, hn, hf⟩
  refine ⟨fun n ↦ extended some point (B n), ?_, fun n ↦ extended_locallyFinite (hf n)⟩
  rw [extended_iUnion]
  exact extended_network continuous_some insert_point_range_some hn

/-- A σ-locally finite k-network is preserved and reflected by the closed extension. -/
theorem sigmaLocallyFiniteKNetwork_iff :
    SigmaLocallyFiniteKNetwork (ClosedExtension X) ↔ SigmaLocallyFiniteKNetwork X := by
  refine ⟨fun _ ↦ SigmaLocallyFiniteKNetwork.of_isInducing isEmbedding_some.isInducing, ?_⟩
  rintro ⟨B, hn, hf⟩
  refine ⟨fun n ↦ extended some point (B n), ?_, fun n ↦ extended_locallyFinite (hf n)⟩
  rw [extended_iUnion]
  exact extended_kNetwork isClosedEmbedding_some insert_point_range_some hn

private theorem countableNetwork_of_insert {i : X → Y} (hi : Continuous i)
    {p : Y} (hp : insert p (range i) = univ) [CountableNetwork X] : CountableNetwork Y := by
  obtain ⟨N, hc, hn⟩ := CountableNetwork.out (X := X)
  exact ⟨_, (hc.image _).insert _, extended_network hi hp hn⟩

private theorem countableKNetwork_of_insert {i : X → Y} (hi : IsClosedEmbedding i)
    {p : Y} (hp : insert p (range i) = univ) [CountableKNetwork X] : CountableKNetwork Y := by
  obtain ⟨N, hc, hn⟩ := CountableKNetwork.out (X := X)
  exact ⟨_, (hc.image _).insert _, extended_kNetwork hi hp hn⟩

/-- Countable networks pass both ways across the closed extension. -/
theorem countableNetwork_iff :
    CountableNetwork (ClosedExtension X) ↔ CountableNetwork X :=
  ⟨fun _ ↦ CountableNetwork.of_isInducing isEmbedding_some.isInducing,
    fun _ ↦ countableNetwork_of_insert continuous_some insert_point_range_some⟩

/-- Countable k-networks pass both ways across the closed extension. -/
theorem countableKNetwork_iff :
    CountableKNetwork (ClosedExtension X) ↔ CountableKNetwork X :=
  ⟨fun _ ↦ CountableKNetwork.of_isInducing isEmbedding_some.isInducing,
    fun _ ↦ countableKNetwork_of_insert isClosedEmbedding_some insert_point_range_some⟩

omit [TopologicalSpace X] in
private theorem insert_point_restrictPreimage {W : Set (ClosedExtension X)} (hp : point ∈ W) :
    insert (⟨point, hp⟩ : W) (range (W.restrictPreimage some)) = univ := by
  rw [range_restrictPreimage, range_some]
  refine eq_univ_of_forall fun z ↦ ?_
  by_cases h : z.val = point
  · exact Or.inl (Subtype.ext h)
  exact Or.inr h

private theorem mem_nhds_insert {x : X} {S : Set X} (hs : S ∈ 𝓝 x) :
    insert point (some '' S) ∈ 𝓝 (x : ClosedExtension X) :=
  mem_nhds_some.mpr ⟨by simpa using hs, mem_insert _ _⟩

/-- A neighbourhood with a countable network extends by adjoining the new point. -/
theorem locallyCountableNetwork_iff :
    LocallyCountableNetwork (ClosedExtension X) ↔ LocallyCountableNetwork X := by
  refine ⟨fun _ ↦ LocallyCountableNetwork.of_embedding isEmbedding_some, fun h ↦ ⟨?_⟩⟩
  intro z
  cases z with
  | point =>
    refine ⟨_, isOpen_singleton_point.mem_nhds rfl, ?_⟩
    have : Countable ({point} : Set (ClosedExtension X)) := (countable_singleton _).to_subtype
    exact CountableNetwork.of_countable
  | coe x =>
    obtain ⟨S, hs, hc⟩ := h.out x
    let W := insert point (some '' S)
    have : CountableNetwork (some ⁻¹' W) := by
      rwa [show some ⁻¹' W = S by simp [W]]
    exact ⟨W, mem_nhds_insert hs, countableNetwork_of_insert
      (isClosedEmbedding_some.restrictPreimage W).continuous
      (insert_point_restrictPreimage (mem_insert _ _))⟩

/-- A neighbourhood with a countable k-network extends by adjoining the new point. -/
theorem locallyCountableKNetwork_iff :
    LocallyCountableKNetwork (ClosedExtension X) ↔ LocallyCountableKNetwork X := by
  refine ⟨fun _ ↦ LocallyCountableKNetwork.of_embedding isEmbedding_some, fun h ↦ ⟨?_⟩⟩
  intro z
  cases z with
  | point =>
    refine ⟨_, isOpen_singleton_point.mem_nhds rfl, ?_⟩
    have : Finite ({point} : Set (ClosedExtension X)) := (finite_singleton _).to_subtype
    exact CountableKNetwork.of_secondCountable
  | coe x =>
    obtain ⟨S, hs, hc⟩ := h.out x
    let W := insert point (some '' S)
    have : CountableKNetwork (some ⁻¹' W) := by
      rwa [show some ⁻¹' W = S by simp [W]]
    exact ⟨W, mem_nhds_insert hs, countableKNetwork_of_insert
      (isClosedEmbedding_some.restrictPreimage W)
      (insert_point_restrictPreimage (mem_insert _ _))⟩

end TopologyByExample.ClosedExtension
