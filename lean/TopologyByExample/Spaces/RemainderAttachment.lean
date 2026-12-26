/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Spectral.Prespectral
public import TopologyByExample.Spaces.StoneCechRemainder

/-!
# Attaching a space to the naturals along free ultrafilters

Let each point of a space G specify a free ultrafilter on the natural
numbers. We make G a closed subspace of a larger space with a dense set
of isolated points indexed by the naturals. An open set must have open
trace on G, and its trace on the naturals must belong to the ultrafilter
of every point it contains in G.

A compact piece of G and a set of isolated points form a compact open
neighbourhood when the piece is open and its ultrafilters are precisely
the free ultrafilters containing that set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterAttachment

open StoneCechRemainder

variable {G : Type*} {q : G → StoneCechRemainder}

/-- The naturals together with the space attached by the map to the remainder. -/
inductive Point (q : G → StoneCechRemainder) where
  /-- An isolated natural number. -/
  | nat (n : ℕ)
  /-- A point of the attached space. -/
  | tip (z : G)

open Point

/-- The set specified by its two traces. -/
def patch (q : G → StoneCechRemainder) (A : Set ℕ) (W : Set G) : Set (Point q) :=
  nat '' A ∪ tip '' W

@[simp] theorem nat_mem_patch {A : Set ℕ} {W : Set G} {n : ℕ} :
    nat n ∈ patch q A W ↔ n ∈ A := by simp [patch]

@[simp] theorem tip_mem_patch {A : Set ℕ} {W : Set G} {z : G} :
    tip z ∈ patch q A W ↔ z ∈ W := by simp [patch]

/-- Collapse each fibre over a free ultrafilter to the ultrafilter itself. -/
def proj : Point q → Ultrafilter ℕ
  | nat n => pure n
  | tip z => (q z).val

variable [TopologicalSpace G]

instance : TopologicalSpace (Point q) where
  IsOpen U := IsOpen (tip ⁻¹' U) ∧ ∀ z, tip z ∈ U → nat ⁻¹' U ∈ (q z).val
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ univ_mem⟩
  isOpen_inter _ _ h k :=
    ⟨h.1.inter k.1, fun z hz ↦ inter_mem (h.2 z hz.1) (k.2 z hz.2)⟩
  isOpen_sUnion S hS := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_iUnion fun s ↦ isOpen_iUnion fun hs ↦ (hS s hs).1
    · intro z hz
      obtain ⟨s, hs, hm⟩ := mem_sUnion.mp hz
      exact mem_of_superset ((hS s hs).2 z hm) (preimage_mono (subset_sUnion_of_mem hs))

theorem isOpen_iff {U : Set (Point q)} :
    IsOpen U ↔ IsOpen (tip ⁻¹' U) ∧ ∀ z, tip z ∈ U → nat ⁻¹' U ∈ (q z).val := Iff.rfl

theorem isOpen_patch {A : Set ℕ} {W : Set G} (ho : IsOpen W) (hs : q '' W ⊆ basicSet A) :
    IsOpen (patch q A W) := by
  rw [isOpen_iff, show tip ⁻¹' patch q A W = W by ext; simp,
    show nat ⁻¹' patch q A W = A by ext; simp]
  exact ⟨ho, fun z hz ↦ hs (mem_image_of_mem q (tip_mem_patch.mp hz))⟩

theorem isOpen_singleton_nat (n : ℕ) : IsOpen ({nat n} : Set (Point q)) := by
  simpa [patch] using isOpen_patch (q := q) (A := {n}) isOpen_empty (by simp)

theorem isClosedEmbedding_tip : IsClosedEmbedding (tip (q := q)) := by
  refine .of_continuous_injective_isClosedMap
    (continuous_def.mpr fun _ h ↦ (isOpen_iff.mp h).1) (fun _ _ h ↦ tip.inj h) ?_
  intro W hW
  rw [← isOpen_compl_iff, isOpen_iff, preimage_compl, preimage_image_eq _ (fun _ _ h ↦ tip.inj h)]
  refine ⟨hW.isOpen_compl, fun z _ ↦ ?_⟩
  rw [preimage_compl, show nat ⁻¹' (tip (q := q) '' W) = ∅ by ext; simp, compl_empty]
  exact univ_mem

theorem continuous_proj (hq : Continuous q) : Continuous (proj (q := q)) := by
  refine ultrafilterBasis_is_basis.continuous_iff.mpr ?_
  rintro _ ⟨A, rfl⟩
  refine ⟨(isClopen_basicSet A).isOpen.preimage hq, fun z hz ↦ ?_⟩
  simpa [preimage, proj] using (show A ∈ (q z).val from hz)

theorem denseRange_nat : DenseRange (nat (q := q)) := by
  rintro (n | z)
  · exact subset_closure (mem_range_self _)
  · refine mem_closure_iff.mpr fun U ho hz ↦ ?_
    obtain ⟨n, hn⟩ := Filter.nonempty_of_mem ((isOpen_iff.mp ho).2 z hz)
    exact ⟨nat n, hn, mem_range_self _⟩

/-- A compact piece carrying every free ultrafilter on a set of naturals
makes that set compact together with the piece. -/
theorem isCompact_patch {A : Set ℕ} {W : Set G} (hw : IsCompact W)
    (hs : basicSet A ⊆ q '' W) : IsCompact (patch q A W) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  obtain ⟨s, hs'⟩ := (hw.image isClosedEmbedding_tip.continuous).elim_finite_subcover
    U ho (Subset.trans subset_union_right hc)
  let V := ⋃ i ∈ s, U i
  have hv : IsOpen V := isOpen_biUnion fun i _ ↦ ho i
  have hfin : (A \ nat ⁻¹' V).Finite := by
    apply (basic_subset_iff _ _).mp
    intro p hp
    obtain ⟨z, hz, rfl⟩ := hs hp
    exact (isOpen_iff.mp hv).2 z (hs' (mem_image_of_mem _ hz))
  obtain ⟨t, ht⟩ := (hfin.image nat).isCompact.elim_finite_subcover U ho
    (Subset.trans (image_mono sdiff_subset) (Subset.trans subset_union_left hc))
  refine ⟨s ∪ t, ?_⟩
  have hsub : V ⊆ ⋃ i ∈ s ∪ t, U i := by
    intro x hx
    obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left t hi, h⟩
  rintro _ (⟨n, hn, rfl⟩ | hz)
  · by_cases hn' : nat n ∈ V
    · exact hsub hn'
    obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp (ht (mem_image_of_mem _ ⟨hn, hn'⟩))
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right s hi, h⟩
  · exact hsub (hs' hz)

/-- Compact open neighbourhoods lift along an open continuous map. -/
theorem prespectralSpace [PrespectralSpace G] (hq : Continuous q) (hop : IsOpenMap q) :
    PrespectralSpace (Point q) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_⟩
  rintro (n | z) U hx ho
  · exact ⟨{nat n}, ⟨isOpen_singleton_nat n, isCompact_singleton⟩,
      rfl, singleton_subset_iff.mpr hx⟩
  obtain ⟨W, ⟨hwo, hwc⟩, hz, hw⟩ := PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open
    (show z ∈ tip ⁻¹' U from hx) (isOpen_iff.mp ho).1
  obtain ⟨A, hA⟩ := exists_basic_eq_of_isClopen (U := q '' W)
    ⟨(hwc.image hq).isClosed, hop W hwo⟩
  let B := A ∩ nat ⁻¹' U
  have hb : basicSet B = q '' W := by
    refine Subset.antisymm ((Subset.trans ?_ hA.subset) : basicSet B ⊆ _) ?_
    · exact fun _ h ↦ mem_of_superset h inter_subset_left
    · rintro _ ⟨w, h, rfl⟩
      exact inter_mem (hA.symm.subset (mem_image_of_mem q h)) ((isOpen_iff.mp ho).2 w (hw h))
  refine ⟨patch q B W, ⟨isOpen_patch hwo hb.symm.subset, isCompact_patch hwc hb.subset⟩,
    tip_mem_patch.mpr hz, ?_⟩
  rintro _ (⟨n, hn, rfl⟩ | ⟨w, h, rfl⟩)
  · exact hn.2
  · exact hw h

end TopologyByExample.UltrafilterAttachment
