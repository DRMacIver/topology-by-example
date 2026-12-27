/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteLowerCovers
public import TopologyByExample.Cardinals.Basic
public import Mathlib.Topology.Compactness.CountablyCompact
import Mathlib.Tactic.TypeStar

/-!
# Open covers of finite lower Vietoris hyperspaces

Taking hit sets and restricting to singletons convert open covers in either
direction without changing which subfamilies cover. In particular neither the
Lindelöf degree nor countable compactness distinguishes the two spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FiniteLower
open Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

private def Transports (f : Set X → Set Y) : Prop :=
  (∀ U, IsOpen U → IsOpen (f U)) ∧
  ∀ {ι : Type u} (U : ι → Set X), (∀ i, IsOpen (U i)) →
    ((⋃ i, f (U i)) = univ ↔ (⋃ i, U i) = univ)

omit [TopologicalSpace X] in
private theorem hit_cover {ι : Type*} (U : ι → Set X) :
    (⋃ i, hit (U i)) = univ ↔ (⋃ i, U i) = univ := by
  constructor
  · intro hc
    apply eq_univ_of_forall
    intro x
    obtain ⟨i, y, hy, h⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ (one x) :
      one x ∈ ⋃ i, hit (U i))
    exact mem_iUnion.mpr ⟨i, Finset.mem_singleton.mp hy ▸ h⟩
  intro hc
  apply eq_univ_of_forall
  intro A
  obtain ⟨x, hx⟩ := A.ne
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ i, U i)
  exact mem_iUnion.mpr ⟨i, x, hx, hi⟩

private theorem trace_cover {ι : Type*} (U : ι → Set (FiniteLower X)) (ho : ∀ i, IsOpen (U i)) :
    (⋃ i, one ⁻¹' U i) = univ ↔ (⋃ i, U i) = univ := by
  constructor
  · intro hc
    apply eq_univ_of_forall
    intro A
    obtain ⟨x, hx⟩ := A.ne
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ i, one ⁻¹' U i)
    exact mem_iUnion.mpr ⟨i, specLE_iff_forall_isOpen.mp
      (upward (Finset.singleton_subset_iff.mpr hx) : SpecLE (one x) A) (U i) (ho i) hi⟩
  intro hc
  rw [← preimage_iUnion, hc, preimage_univ]

private theorem degree_le {f : Set X → Set Y} (h : Transports f) :
    lindelofDegree X ≤ lindelofDegree Y := by
  refine (lindelofDegree_le_iff (aleph0_le_lindelofDegree Y)).mpr fun U ho hc ↦ ?_
  have hu : (⋃ V : U, f V.val) = univ :=
    (h.2 Subtype.val (fun V ↦ ho V V.property)).mpr (by simpa [sUnion_eq_iUnion] using hc)
  obtain ⟨I, hI, hi⟩ := exists_indexed_subcover_of_lindelofDegree_le le_rfl
    (fun V : U ↦ h.1 V.val (ho V V.property)) hu
  let g (i : I) := i.val.val
  refine ⟨range g, forall_mem_range.mpr fun i ↦ i.val.property,
    Cardinal.mk_range_le.trans (Cardinal.lift_le.mp hI), ?_⟩
  rw [sUnion_range]
  apply (h.2 g (fun i ↦ ho _ i.val.property)).mp
  simpa only [g, iUnion_subtype] using hi

/-- The Lindelöf degree is unchanged by the finite lower Vietoris construction. -/
theorem lindelofDegree_eq : lindelofDegree (FiniteLower X) = lindelofDegree X :=
  le_antisymm (degree_le (f := fun V ↦ one ⁻¹' V)
    ⟨fun _ ho ↦ ho.preimage cont_one, trace_cover⟩)
    (degree_le (f := hit) ⟨fun _ ho ↦ open_hit ho, fun U _ ↦ hit_cover U⟩)

/-- The finite lower Vietoris construction preserves and reflects the Lindelöf property. -/
theorem lindelof_iff : LindelofSpace (FiniteLower X) ↔ LindelofSpace X := by
  rw [← lindelofDegree_eq_aleph0_iff, lindelofDegree_eq, lindelofDegree_eq_aleph0_iff]

/-- The finite lower Vietoris construction preserves and reflects countable compactness. -/
theorem countablyCompact_iff :
    CountablyCompactSpace (FiniteLower X) ↔ CountablyCompactSpace X := by
  rw [← isCountablyCompact_univ_iff, ← isCountablyCompact_univ_iff,
    isCountablyCompact_iff_countable_open_cover, isCountablyCompact_iff_countable_open_cover]
  constructor
  · intro h U ho hc
    obtain ⟨I, hi⟩ := h (fun i ↦ hit (U i)) (fun i ↦ open_hit (ho i))
      (univ_subset_iff.mpr ((hit_cover U).mpr (univ_subset_iff.mp hc)))
    refine ⟨I, univ_subset_iff.mpr ?_⟩
    simpa only [iUnion_subtype] using (hit_cover (fun i : I ↦ U i.val)).mp
      (by simpa only [iUnion_subtype] using univ_subset_iff.mp hi)
  intro h U ho hc
  obtain ⟨I, hi⟩ := h (fun i ↦ one ⁻¹' U i) (fun i ↦ (ho i).preimage cont_one)
    (univ_subset_iff.mpr ((trace_cover U ho).mpr (univ_subset_iff.mp hc)))
  refine ⟨I, univ_subset_iff.mpr ?_⟩
  simpa only [iUnion_subtype] using (trace_cover (fun i : I ↦ U i.val) (fun i ↦ ho i.val)).mp
    (by simpa only [iUnion_subtype] using univ_subset_iff.mp hi)

/-- Saturating the singletons from a compact cover gives a compact cover. -/
theorem sigmaCompact [SigmaCompactSpace X] : SigmaCompactSpace (FiniteLower X) := by
  obtain ⟨K, hk, hc⟩ := SigmaCompactSpace.exists_compact_covering (X := X)
  refine SigmaCompactSpace_iff_exists_compact_covering.mpr
    ⟨fun n ↦ saturation (one '' K n), fun n ↦ IsCompact.saturation ((hk n).image cont_one),
      eq_univ_of_forall fun A ↦ ?_⟩
  obtain ⟨x, hx⟩ := A.ne
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ i, K i)
  exact mem_iUnion.mpr ⟨i, mem_saturation_iff.mpr ⟨one x, mem_image_of_mem _ hi,
    upward (Finset.singleton_subset_iff.mpr hx)⟩⟩

/-- For a Hausdorff space the singletons form a closed copy. -/
theorem sigmaCompact_of_extension [T2Space X] [SigmaCompactSpace (FiniteLower X)] :
    SigmaCompactSpace X :=
  closedEmbedding.sigmaCompactSpace

end TopologyByExample.FiniteLower
