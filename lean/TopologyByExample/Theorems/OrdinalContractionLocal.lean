/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalContractionCompact
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Semilocally contractible completely normal spaces

For a semilocally contractible ambient space the compactness argument
applies on closed neighbourhoods. It gives closedness of ω-bounded
subspaces as well as local compactness and countable tightness when the
whole space is ω-bounded.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalContraction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Countable tightness follows by applying the obstruction once more to the
free sequence given by Arhangel'skiĭ's theorem for compact Hausdorff spaces. -/
theorem tight [T2Space Y] [CompletelyNormalSpace Y]
    (e : C(X, Y)) (he : IsEmbedding e) (hh : e.Nullhomotopic)
    (hw : ∀ s : Set X, s.Countable → IsCompact (closure s)) : CountablyTightSpace X := by
  have : T2Space X := he.t2Space
  have : CompactSpace X := compact e he hh hw
  by_contra hn
  obtain ⟨x, hx⟩ := CompactHausdorff.compact_t2_not_countablyTight_exists_free_sequence hn
  exact no_free e he hh x (fun _ ↦ isClosed_closure.isCompact) hx

/-- Both conclusions for a nullhomotopic embedding. -/
theorem compact_tight [T2Space Y] [CompletelyNormalSpace Y]
    (e : C(X, Y)) (he : IsEmbedding e) (hh : e.Nullhomotopic)
    (hw : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    CompactSpace X ∧ CountablyTightSpace X :=
  ⟨compact e he hh hw, tight e he hh hw⟩

private def incl (A : Set X) : C(A, X) := ⟨Subtype.val, continuous_subtypeVal⟩

private theorem restrict {A B : Set X} (hAB : A ⊆ B)
    (h : (incl B).Nullhomotopic) : (incl A).Nullhomotopic :=
  h.comp_left (⟨fun a ↦ ⟨a.val, hAB a.property⟩, continuous_subtypeVal.subtype_mk _⟩ : C(A, B))

private theorem bounded_closed {D : Set X} (hd : IsClosed D)
    (hw : ∀ s : Set X, s.Countable → IsCompact (closure s))
    (s : Set D) (hs : s.Countable) : IsCompact (closure s) := by
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
  exact hd.isClosedEmbedding_subtypeVal.isCompact_preimage (hw _ (hs.image _))

private theorem meet {x : X} {A D : Set X} (hx : x ∈ closure A) (hd : D ∈ 𝓝 x) :
    x ∈ closure (A ∩ D) := by
  rw [inter_comm]
  exact closure_mono (inter_subset_inter_left _ interior_subset)
    (isOpen_interior.inter_closure ⟨mem_interior_iff_mem_nhds.mpr hd, hx⟩)

variable [T2Space X] [CompletelyNormalSpace X]

private theorem closed_nhds (h : LocalHomotopy.SemiContractible X) (x : X) :
    ∃ D ∈ 𝓝 x, IsClosed D ∧ (incl D).Nullhomotopic := by
  obtain ⟨U, hu, hh⟩ := h x
  obtain ⟨D, hd, hc, hs⟩ := exists_mem_nhds_isClosed_subset hu
  exact ⟨D, hd, hc, restrict hs hh⟩

/-- Semilocal contractibility suffices for local compactness. -/
theorem local_compact (h : LocalHomotopy.SemiContractible X)
    (hw : ∀ s : Set X, s.Countable → IsCompact (closure s)) : WeaklyLocallyCompactSpace X := by
  constructor
  intro x
  obtain ⟨D, hd, hc, hh⟩ := closed_nhds h x
  exact ⟨D, isCompact_iff_compactSpace.mpr
    (compact (incl D) IsEmbedding.subtypeVal hh (bounded_closed hc hw)), hd⟩

/-- Semilocal contractibility also suffices for countable tightness. -/
theorem local_tight (h : LocalHomotopy.SemiContractible X)
    (hw : ∀ s : Set X, s.Countable → IsCompact (closure s)) : CountablyTightSpace X := by
  constructor
  intro A x hx
  obtain ⟨D, hd, hc, hh⟩ := closed_nhds h x
  have ht := tight (incl D) IsEmbedding.subtypeVal hh (bounded_closed hc hw)
  let y : D := ⟨x, mem_of_mem_nhds hd⟩
  have hy : y ∈ closure (Subtype.val ⁻¹' A : Set D) := by
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, image_preimage_eq_inter_range,
      Subtype.range_val]
    exact meet hx hd
  obtain ⟨C, hs, hC, hm⟩ := ht.out _ _ hy
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image] at hm
  exact ⟨_, image_subset_iff.mpr hs, hC.image _, hm⟩

/-- Every ω-bounded subspace of a semilocally contractible completely normal
Hausdorff space is closed. Each point has a closed neighbourhood meeting the
subspace in a compact set. -/
theorem closed_bounded (h : LocalHomotopy.SemiContractible X) (A : Set X)
    (hw : ∀ s : Set A, s.Countable → IsCompact (closure s)) : IsClosed A := by
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  obtain ⟨D, hd, hc, hh⟩ := closed_nhds h x
  let C : Set A := Subtype.val ⁻¹' D
  let f := (incl A).comp (incl C)
  have he : IsEmbedding f := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  have hf : f.Nullhomotopic :=
    hh.comp_left (⟨fun z ↦ ⟨z.val.val, z.property⟩, f.continuous.subtype_mk _⟩ : C(C, D))
  have : CompactSpace C := compact f he hf
    (bounded_closed (hc.preimage continuous_subtypeVal) hw)
  have hr : range f = A ∩ D := by
    ext z
    constructor
    · rintro ⟨w, rfl⟩
      exact ⟨w.val.property, w.property⟩
    · exact fun hz ↦ ⟨⟨⟨z, hz.1⟩, hz.2⟩, rfl⟩
  have hk := isCompact_range f.continuous
  rw [hr] at hk
  exact (closure_minimal Subset.rfl hk.isClosed (meet hx hd)).1

/-- The strongly KC conclusion follows whenever all countably compact
subspaces are ω-bounded, in particular under PFA. -/
theorem stronglyKC (h : LocalHomotopy.SemiContractible X)
    (hw : ∀ A : Set X, IsCountablyCompact A →
      ∀ s : Set A, s.Countable → IsCompact (closure s)) : StronglyKCSpace X :=
  ⟨fun A ha ↦ closed_bounded h A (hw A ha)⟩

end TopologyByExample.OrdinalContraction
