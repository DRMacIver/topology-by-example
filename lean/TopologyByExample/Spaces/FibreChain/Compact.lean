/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibreChain.Base
public import TopologyByExample.Theorems.DomainTheoryProperties
import Mathlib.Data.Set.Finite.Lemmas
import Mathlib.Topology.Compactness.LocallyCompact
import Mathlib.Topology.Baire.Lemmas

/-!
# Compactness and Baireness for finite chains

A set with compact projection has a compact section picking the least
point in each nonempty fibre trace. Open sets covering this section
automatically cover the whole set. The top section, on the other hand,
detects the projections of saturated sets, including open sets. It
makes intersections of compact saturated sets and countable intersections
of dense opens tractable on the base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.FibreChain

variable {X : Type} [TopologicalSpace X] {n : X → ℕ}

/-- The base projection is an open quotient map. -/
theorem isOpenQuotientMap_base : IsOpenQuotientMap (Space.base (n := n)) :=
  ⟨fun x ↦ ⟨bottom n x, rfl⟩, continuous_base, open_base⟩

private theorem exists_least_section (K : Set (Space n)) :
    ∃ f : X → Space n, Continuous f ∧ ∀ z ∈ K, f z.base ∈ K ∧ z ⤳ f z.base := by
  have least (x : X) : ∃ i : Fin (n x + 1), ∀ j,
      (⟨x, j⟩ : Space n) ∈ K → (⟨x, i⟩ : Space n) ∈ K ∧ i ≤ j := by
    let S := {j | (⟨x, j⟩ : Space n) ∈ K}
    by_cases h : S.Nonempty
    · obtain ⟨i, hi, hm⟩ := S.exists_min_image id (toFinite S) h
      exact ⟨i, fun j hj ↦ ⟨hi, hm j hj⟩⟩
    exact ⟨0, fun j hj ↦ (h ⟨j, hj⟩).elim⟩
  choose i hi using least
  refine ⟨fun x ↦ ⟨x, i x⟩, continuous_section (fun _ ↦ rfl), ?_⟩
  rintro ⟨x, j⟩ hj
  exact ⟨(hi x j hj).1, specializes_iff_forall_open.mpr fun _ hs ↦
    (isOpen_iff.mp hs).1 x (i x) j (hi x j hj).2⟩

/-- Compactness of a set is equivalent to compactness of its projection. -/
theorem isCompact_iff {K : Set (Space n)} :
    IsCompact K ↔ IsCompact (Space.base '' K) := by
  refine ⟨fun h ↦ h.image continuous_base, fun h ↦ ?_⟩
  obtain ⟨f, hf, hmin⟩ := exists_least_section K
  have hsub : f '' (Space.base '' K) ⊆ K := by
    rintro _ ⟨_, ⟨z, hz, rfl⟩, rfl⟩
    exact (hmin z hz).1
  refine isCompact_iff_finite_subcover.mpr fun U hu hU ↦ ?_
  obtain ⟨s, hs⟩ := (h.image hf).elim_finite_subcover U hu (hsub.trans hU)
  refine ⟨s, fun z hz ↦ (hmin z hz).2.mem_open (isOpen_iUnion fun i ↦
    isOpen_iUnion fun _ ↦ hu i) (hs ?_)⟩
  exact mem_image_of_mem _ (mem_image_of_mem _ hz)

/-- A full inverse image is compact precisely when the original set is compact. -/
theorem isCompact_preimage_base_iff {K : Set X} :
    IsCompact ((Space.base (n := n)) ⁻¹' K) ↔ IsCompact K := by
  rw [isCompact_iff, image_preimage_eq K isOpenQuotientMap_base.surjective]

/-- Replacing each point by a finite chain preserves and reflects compactness. -/
theorem compactSpace_iff : CompactSpace (Space n) ↔ CompactSpace X := by
  rw [← isCompact_univ_iff, ← isCompact_univ_iff]
  exact isCompact_preimage_base_iff (n := n) (K := univ)

/-- Every point has a compact neighbourhood exactly when this holds on the base. -/
theorem weaklyLocallyCompactSpace_iff :
    WeaklyLocallyCompactSpace (Space n) ↔ WeaklyLocallyCompactSpace X := by
  refine ⟨fun _ ↦ (isOpenQuotientMap_base (n := n)).weaklyLocallyCompactSpace,
    fun _ ↦ ⟨fun z ↦ ?_⟩⟩
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds z.base
  exact ⟨_, isCompact_preimage_base_iff.mpr hk, continuous_base.continuousAt hn⟩

/-- A saturated set meets a fibre exactly when it contains its top. -/
theorem image_base_eq_preimage_top {K : Set (Space n)} (h : IsSaturated K) :
    Space.base '' K = top n ⁻¹' K := by
  ext x
  constructor
  · rintro ⟨z, hz, rfl⟩
    exact isSaturated_iff_forall_specLE.mp h z hz _ (specLE_iff_specializes.mpr
      (specializes_top z))
  exact fun hx ↦ ⟨top n x, hx, rfl⟩

private theorem saturated_preimage {Y : Type} [TopologicalSpace Y] {f : X → Y}
    (hf : Continuous f) {S : Set Y} (hs : IsSaturated S) : IsSaturated (f ⁻¹' S) :=
  isSaturated_iff_forall_specLE.mpr fun _ hx _ hxy ↦
    isSaturated_iff_forall_specLE.mp hs _ hx _ (hxy.map hf)

/-- On saturated sets the projection commutes with intersections, so
coherence passes in both directions. -/
theorem coherentSpace_iff : CoherentSpace (Space n) ↔ CoherentSpace X := by
  constructor
  · intro _
    constructor
    intro K L hk sk hl sl
    rw [← isCompact_preimage_base_iff (n := n), preimage_inter]
    exact CoherentSpace.isCompact_inter _ _ (isCompact_preimage_base_iff.mpr hk)
      (saturated_preimage continuous_base sk) (isCompact_preimage_base_iff.mpr hl)
      (saturated_preimage continuous_base sl)
  intro _
  constructor
  intro K L hk sk hl sl
  rw [isCompact_iff, image_base_eq_preimage_top (sk.inter sl), preimage_inter]
  rw [isCompact_iff, image_base_eq_preimage_top sk] at hk
  rw [isCompact_iff, image_base_eq_preimage_top sl] at hl
  exact CoherentSpace.isCompact_inter _ _ hk (saturated_preimage continuous_top sk)
    hl (saturated_preimage continuous_top sl)

/-- The top section of the projection has dense range. -/
theorem denseRange_top : DenseRange (top n) :=
  dense_iff_inter_open.mpr fun _ hu ⟨z, hz⟩ ↦
    ⟨_, (specializes_top z).mem_open hu hz, mem_range_self _⟩

/-- The top section sends a dense intersection on the base into the
intersection of the corresponding dense open sets upstairs. -/
theorem baireSpace_iff : BaireSpace (Space n) ↔ BaireSpace X := by
  refine ⟨fun _ ↦ (isOpenQuotientMap_base (n := n)).baireSpace,
    fun _ ↦ ⟨fun f ho hd ↦ ?_⟩⟩
  have h : Dense (⋂ i, Space.base '' f i) := dense_iInter_of_isOpen_nat
    (fun i ↦ open_base _ (ho i))
    (fun i ↦ isOpenQuotientMap_base.surjective.denseRange.dense_image continuous_base (hd i))
  refine denseRange_top.dense_of_mapsTo continuous_top h fun x hx ↦ mem_iInter.mpr fun i ↦ ?_
  have hi := mem_iInter.mp hx i
  rw [image_base_eq_preimage_top (IsOpen.isSaturated (ho i))] at hi
  exact hi

end TopologyByExample.FibreChain
