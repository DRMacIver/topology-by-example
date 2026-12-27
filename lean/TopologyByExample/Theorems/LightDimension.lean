/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Dimension lowering for light maps

A continuous map from a compact Hausdorff space to a Hausdorff space with totally
disconnected fibres bounds the covering dimension of its domain by that of its codomain.
Each fibre admits a clopen partition subordinate to a given finite open cover. Extending
the pieces to disjoint open sets lets us use the same partition over a neighbourhood
of the image point. A shrinking on the codomain then controls the multiplicity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.MonotoneLight

variable {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [CompactSpace A] [T2Space A] [T2Space B]

/-- Extend a partition of a compact totally disconnected subspace to disjoint open
sets, still subordinate to the prescribed cover. -/
theorem split_fibre {F : Set A} (hF : IsClosed F) (hd : IsTotallyDisconnected F)
    {m : ℕ} (U : Fin m → Set A) (ho : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ) :
    ∃ O : Fin m → Set A, (∀ i, IsOpen (O i)) ∧ (∀ i, O i ⊆ U i) ∧
      Pairwise (Disjoint on O) ∧ F ⊆ ⋃ i, O i := by
  have : CompactSpace F := isCompact_iff_compactSpace.mp hF.isCompact
  have : TotallyDisconnectedSpace F := totallyDisconnectedSpace_subtype_iff.mpr hd
  have hcov : (⋃ i, (Subtype.val : F → A) ⁻¹' U i) = univ := by
    rw [← preimage_iUnion, hc, preimage_univ]
  obtain ⟨P, hPo, hPU, hPc, hPn⟩ :=
    PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero m _
      (fun i ↦ (ho i).preimage continuous_subtypeVal) hcov
  have hPd : Pairwise (Disjoint on P) := by
    intro i j hij
    exact disjoint_left.mpr fun x hi hj ↦
      hij ((ncard_le_one_iff_subsingleton.mp (hPn x)) hi hj)
  have hPcl (i : Fin m) : IsClosed (P i) := by
    have he : (P i)ᶜ = ⋃ j ≠ i, P j := by
      ext x
      constructor
      · intro hx
        obtain ⟨j, hj⟩ := mem_iUnion.mp (show x ∈ ⋃ j, P j by rw [hPc]; trivial)
        exact mem_iUnion₂.mpr ⟨j, fun h ↦ hx (h ▸ hj), hj⟩
      · intro hx
        obtain ⟨j, hji, hj⟩ := mem_iUnion₂.mp hx
        exact disjoint_left.mp (hPd hji) hj
    rw [← isOpen_compl_iff, he]
    exact isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ hPo j
  let C (i : Fin m) := Subtype.val '' P i
  have hC (i : Fin m) : IsClosed (C i) := hF.isClosedMap_subtypeVal _ (hPcl i)
  have hsep : Pairwise (Disjoint on fun i ↦ 𝓝ˢ (C i)) := by
    intro i j hij
    apply disjoint_nhdsSet_nhdsSet (hC i) (hC j)
    exact disjoint_image_of_injective Subtype.val_injective (hPd hij)
  obtain ⟨D, hD, hDd⟩ :=
    hsep.exists_mem_filter_basis_of_disjoint (fun i ↦ hasBasis_nhdsSet (C i))
  refine ⟨fun i ↦ D i ∩ U i, fun i ↦ (hD i).1.inter (ho i),
    fun _ ↦ inter_subset_right, ?_, ?_⟩
  · exact fun _ _ hij ↦ (hDd hij).mono inter_subset_left inter_subset_left
  · intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show (⟨x, hx⟩ : F) ∈ ⋃ i, P i by rw [hPc]; trivial)
    exact mem_iUnion.mpr ⟨i, (hD i).2 ⟨_, hi, rfl⟩, hPU i hi⟩

omit [CompactSpace A] [T2Space A] [T2Space B] in
/-- An order bound on a finite open cover of the target pulls back along a
continuous map if each inverse image splits into disjoint open pieces
subordinate to the prescribed cover of the domain. -/
theorem shrink_of_split {n k m : ℕ} (f : C(A, B)) (hB : CoveringDimLe B n)
    (U : Fin m → Set A) (V : Fin k → Set B) (hVo : ∀ j, IsOpen (V j))
    (hVc : (⋃ j, V j) = univ) (O : Fin k → Fin m → Set A) (hOo : ∀ j i, IsOpen (O j i))
    (hOU : ∀ j i, O j i ⊆ U i) (hOd : ∀ j, Pairwise (Disjoint on O j))
    (hOc : ∀ j, f ⁻¹' V j ⊆ ⋃ i, O j i) :
    ∃ T : Fin m → Set A, (∀ i, IsOpen (T i)) ∧ (∀ i, T i ⊆ U i) ∧ (⋃ i, T i) = univ ∧
      ∀ x, {i | x ∈ T i}.ncard ≤ n + 1 := by
  obtain ⟨W, hWo, hWV, hWc, hWn⟩ := hB _ _ hVo hVc
  let T (i : Fin m) := ⋃ j, f ⁻¹' W j ∩ O j i
  refine ⟨T, fun i ↦ isOpen_iUnion fun j ↦ ((hWo j).preimage f.continuous).inter (hOo _ i),
    fun i ↦ iUnion_subset fun j ↦ inter_subset_right.trans (hOU _ i), ?_, ?_⟩
  · apply eq_univ_of_forall
    intro x
    obtain ⟨j, hj⟩ := mem_iUnion.mp (show f x ∈ ⋃ j, W j by rw [hWc]; trivial)
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hOc j (hWV j hj))
    exact mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨j, hj, hi⟩⟩
  -- At a point, distinct sets of the shrinking require distinct base sets.
  · intro x
    let I := {i | x ∈ T i}
    let J := {j | f x ∈ W j}
    have hp (i : I) : ∃ j : J, x ∈ O j i := by
      obtain ⟨j, hj, hi⟩ := mem_iUnion.mp i.property
      exact ⟨⟨j, hj⟩, hi⟩
    choose g hg using hp
    have hinj : Injective g := by
      intro i k he
      apply Subtype.ext
      by_contra h
      exact disjoint_left.mp (hOd _ h) (hg i) (he.symm ▸ hg k)
    refine le_trans (show I.ncard ≤ J.ncard from ?_) (hWn (f x))
    rw [← Nat.card_coe_set_eq, ← Nat.card_coe_set_eq]
    exact Nat.card_le_card_of_injective g hinj

/-- The covering dimension of the compact Hausdorff domain of a light map to a
Hausdorff space is at most the covering dimension of the codomain. -/
theorem coveringDimLe_of_light {n : ℕ} (f : C(A, B))
    (hf : ∀ b : B, IsTotallyDisconnected (f ⁻¹' {b})) (hB : CoveringDimLe B n) :
    CoveringDimLe A n := by
  classical
  rcases isEmpty_or_nonempty A with h | h
  · exact PolishSpaces.coveringDimLe_of_isEmpty n
  obtain ⟨a⟩ := h
  intro m U ho hc
  choose O hOo hOU hOd hOc using fun b ↦
    split_fibre (isClosed_singleton.preimage f.continuous) (hf b) U ho hc
  -- The disjoint sets for a fibre work over this entire neighbourhood.
  let V (b : B) := (f '' (⋃ i, O b i)ᶜ)ᶜ
  have hVo (b : B) : IsOpen (V b) :=
    (((isOpen_iUnion (hOo b)).isClosed_compl.isCompact.image f.continuous).isClosed).isOpen_compl
  have hVc : range f ⊆ ⋃ b, V b := by
    intro b _
    refine mem_iUnion.mpr ⟨b, ?_⟩
    rintro ⟨x, hx, he⟩
    exact hx (hOc b he)
  obtain ⟨s, hs⟩ := (isCompact_range f.continuous).elim_finite_subcover V hVo hVc
  -- Every V b also contains the complement of the range.
  let e := (Fintype.equivFin ↥s).symm
  have hcov : (⋃ j, V (e j)) = univ := by
    apply eq_univ_of_forall
    intro b
    have hb : b ∈ ⋃ c ∈ s, V c := by
      by_cases hr : b ∈ range f
      · exact hs hr
      obtain ⟨c, hcs, _⟩ := mem_iUnion₂.mp (hs (mem_range_self a))
      exact mem_iUnion₂.mpr ⟨c, hcs, fun h ↦ hr (image_subset_range _ _ h)⟩
    obtain ⟨c, hcs, hc⟩ := mem_iUnion₂.mp hb
    exact mem_iUnion.mpr ⟨e.symm ⟨c, hcs⟩, by simpa using hc⟩
  refine shrink_of_split f hB U _ (fun j ↦ hVo (e j)) hcov (fun j ↦ O (e j))
    (fun j ↦ hOo _) (fun j ↦ hOU _) (fun j ↦ hOd _) ?_
  intro j x hx
  by_contra h
  exact hx ⟨x, h, rfl⟩

end TopologyByExample.MonotoneLight
