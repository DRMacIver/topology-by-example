/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveUnions
public import Mathlib.Topology.Sets.VietorisTopology
import TopologyByExample.Theorems.CpFanIndexed
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.Maps.Proper.Basic

/-!
# The Vietoris hyperspace and projective covering properties

For a compact space Y and a continuous map from X × Y to a separable
metrizable space Z, taking the compact set over each point of X gives
a continuous map from X to the Vietoris hyperspace of Z. This hyperspace
is again separable metrizable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.Projectively

open CoverGames SelectionPrinciples

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

attribute [local instance] TopologicalSpace.vietoris in
/-- Continuity of the compact sets obtained by varying the first coordinate. -/
theorem continuous_sections [CompactSpace Y] {f : X × Y → Z} (hf : Continuous f) :
    Continuous (fun x ↦ (⟨range (fun y ↦ f (x, y)), isCompact_range
      (hf.comp (continuous_const.prodMk continuous_id))⟩ : Compacts Z)) := by
  have he (S : Set Z) : (fun x ↦ range (fun y ↦ f (x, y))) ⁻¹' S.powerset =
      (Prod.fst '' (f ⁻¹' Sᶜ))ᶜ := by
    ext x
    constructor
    · rintro h ⟨⟨a, b⟩, hab, rfl⟩
      exact hab (h (mem_range_self b))
    · rintro h _ ⟨b, rfl⟩
      exact by_contra fun hn ↦ h ⟨(x, b), hn, rfl⟩
  refine Compacts.isEmbedding_coe.isInducing.continuous_iff.mpr ?_
  change Continuous (fun x ↦ range (fun y ↦ f (x, y)))
  refine vietoris.continuous_iff.mpr ⟨fun U hu ↦ ?_, fun F hc ↦ ?_⟩
  · rw [he]
    exact (isClosedMap_fst_of_compactSpace _ (hu.isClosed_compl.preimage hf)).isOpen_compl
  · rw [he]
    exact (isOpenMap_fst _ (hc.isOpen_compl.preimage hf)).isClosed_compl

/-- A σ-compact family of compact sets has σ-compact union. -/
theorem sigmaCompact_union (A : Set (Compacts Z)) (h : SigmaCompactSpace A)
    (hc : ∀ z, ∃ K : A, z ∈ K.val) : SigmaCompactSpace Z := by
  have he : (⋃ n, ⋃ K ∈ Subtype.val '' compactCovering A n, (K : Set Z)) = univ := by
    apply eq_univ_of_forall
    intro z
    obtain ⟨K, hk⟩ := hc z
    obtain ⟨n, hn⟩ := exists_mem_compactCovering K
    exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ hn, hk⟩⟩
  rw [← isSigmaCompact_univ_iff, ← he]
  exact isSigmaCompact_iUnion_of_isCompact _ fun n ↦
    Compacts.isCompact_biUnion_coe_of_isCompact
      ((isCompact_compactCovering A n).image continuous_subtypeVal)

private def neighbourhood (A : Set (Compacts Z)) (U : Set (Set Z)) (s : Finset U) :
    Set A := {K | (K.val : Set Z) ⊆ ⋃ i ∈ s, i.val}

private theorem open_neighbourhood (A : Set (Compacts Z)) {U : Set (Set Z)}
    (hu : ∀ V ∈ U, IsOpen V) (s : Finset U) : IsOpen (neighbourhood A U s) :=
  (Compacts.isOpen_subsets_of_isOpen
    (isOpen_biUnion fun i _ ↦ hu i.val i.property)).preimage continuous_subtypeVal

private theorem cover_neighbourhood (A : Set (Compacts Z)) {U : Set (Set Z)}
    (hu : ∀ V ∈ U, IsOpen V) (hc : ∀ x, ∃ V ∈ U, x ∈ V) (K : A) :
    ∃ s, K ∈ neighbourhood A U s :=
  K.val.isCompact.elim_finite_subcover (fun i : U ↦ i.val) (fun i ↦ hu _ i.property)
    fun x _ ↦ mem_iUnion.mpr <| by
      obtain ⟨V, hv, hx⟩ := hc x
      exact ⟨⟨V, hv⟩, hx⟩

/-- The union of a Hurewicz family of compact sets is Hurewicz. -/
theorem hurewicz_union (A : Set (Compacts Z)) (h : Hurewicz A)
    (hc : ∀ z, ∃ K : A, z ∈ K.val) : Hurewicz Z := by
  classical
  apply Hurewicz.of_select
  intro U hu
  obtain ⟨F, hF⟩ := h.select (fun n ↦ neighbourhood A (U n))
    (fun n ↦ open_neighbourhood A (hu n).isOpen)
    fun n ↦ cover_neighbourhood A (hu n).isOpen (hu n).covers
  refine ⟨fun n ↦ (F n).biUnion id, fun z ↦ ?_⟩
  obtain ⟨K, hk⟩ := hc z
  filter_upwards [hF K] with n ⟨s, hs, hm⟩
  obtain ⟨i, hi, hz⟩ := mem_iUnion₂.mp (hm hk)
  exact ⟨i, Finset.mem_biUnion.mpr ⟨s, hs, hi⟩, hz⟩

/-- The union of a Menger family of compact sets is Menger. -/
theorem menger_union (A : Set (Compacts Z)) (h : Wins .point .fin .sequence A)
    (hc : ∀ z, ∃ K : A, z ∈ K.val) : Wins .point .fin .sequence Z := by
  classical
  apply Wins.of_selections
  intro U hu
  let V n := neighbourhood A (U n)
  have hl (n) : Legal .point (range (V n)) := by
    refine ⟨range_nonempty _, ?_, fun e ↦ (e rfl).elim, ?_⟩
    · rintro _ ⟨s, rfl⟩
      exact open_neighbourhood A (hu n).2.1 s
    rintro _ ⟨K, rfl⟩
    obtain ⟨s, hs⟩ := cover_neighbourhood A (hu n).2.1 (fun z ↦ by
      obtain ⟨W, hw, hz⟩ := (hu n).2.2.2 {z} ⟨z, rfl⟩
      exact ⟨W, hw, hz rfl⟩) K
    exact ⟨V n s, mem_range_self _, singleton_subset_iff.mpr hs⟩
  obtain ⟨F, _, hw⟩ := h.out
  obtain ⟨hb, hw⟩ := hw _ hl
  let B n := F (fun i ↦ range (V i)) n
  choose s hs using fun n (v : B n) ↦ (hb n).1 v.property
  have hfin (n) : (B n).Finite := (hb n).2
  let D (n) := ⋃ v : B n, (s n v : Set (U n))
  refine ⟨fun n ↦ Subtype.val '' D n, fun n ↦ ⟨image_subset_iff.mpr fun i _ ↦ i.property, ?_⟩, ?_⟩
  · have := (hfin n).to_subtype
    exact (finite_iUnion fun v ↦ (s n v).finite_toSet).image _
  rintro _ ⟨z, rfl⟩
  obtain ⟨K, hk⟩ := hc z
  obtain ⟨v, hv, hm⟩ := hw {K} ⟨K, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  let w : B n := ⟨v, hn⟩
  have ht : K ∈ V n (s n w) := by rw [hs]; exact hm rfl
  obtain ⟨i, hi, hz⟩ := mem_iUnion₂.mp (ht hk)
  have hi' : i ∈ D n := mem_iUnion.mpr ⟨w, hi⟩
  exact ⟨_, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hi'⟩, singleton_subset_iff.mpr hz⟩

end TopologyByExample.Projectively
