/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Conj5RestorationBasic

/-!
# The restoration ultrafilter or two disjoint countable cores

The intersection-dispersion theorem forces the nonsmall restorations of a
countable dispersion set to form a free ultrafilter unless a connected Polish
subspace already has two disjoint countable dispersion sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Restoration

variable {X : Type*}

/-- Restore a chosen subset of a countable core inside a given subspace. -/
@[expose] def restore (Y D : Set X) (A : Set D) : Set X := (Y \ D) ∪ Subtype.val '' A

/-- Restoring more of the core enlarges the restored subspace. -/
theorem restore_mono (Y D : Set X) {A B : Set D} (hAB : A ⊆ B) :
    restore Y D A ⊆ restore Y D B := union_subset_union_right _ (image_mono hAB)

/-- Restorations stay in the subspace when the core does. -/
theorem restore_subset {Y D : Set X} (hDY : D ⊆ Y) (A : Set D) : restore Y D A ⊆ Y := by
  rintro x (hx | ⟨d, _, rfl⟩)
  · exact hx.1
  · exact hDY d.property

/-- The empty restoration is the complement of the core. -/
@[simp] theorem restore_empty (Y D : Set X) : restore Y D ∅ = Y \ D := by
  simp [restore]

/-- Restoring the whole core recovers the subspace. -/
theorem restore_univ {Y D : Set X} (hDY : D ⊆ Y) : restore Y D univ = Y := by
  simp only [restore, image_univ, Subtype.range_coe]
  exact sdiff_union_of_subset hDY

/-- Intersections of supports correspond to intersections of restorations. -/
theorem restore_inter (Y D : Set X) (A B : Set D) :
    restore Y D (A ∩ B) = restore Y D A ∩ restore Y D B := by
  rw [restore, image_inter Subtype.val_injective, union_inter_distrib_left]
  rfl

/-- Unions of supports correspond to unions of restorations. -/
theorem restore_union (Y D : Set X) (A B : Set D) :
    restore Y D (A ∪ B) = restore Y D A ∪ restore Y D B := by
  ext x
  simp only [restore, mem_union, mem_image]
  aesop

/-- Complementary supports restore the entire subspace between them. -/
theorem restore_union_compl {Y D : Set X} (hDY : D ⊆ Y) (A : Set D) :
    restore Y D A ∪ restore Y D Aᶜ = Y := by
  rw [← restore_union, union_compl_self, restore_univ hDY]

/-- A restoration deletes only core points. -/
theorem diff_restore_subset (Y D : Set X) (A : Set D) : Y \ restore Y D A ⊆ D := by
  intro x hx
  by_contra hn
  exact hx.2 (Or.inl ⟨hx.1, hn⟩)

variable [TopologicalSpace X]

/-- Restorations in a G-delta subspace are G-delta when the core is countable. -/
theorem isGδ_restore [T1Space X] {Y D : Set X} (hY : IsGδ Y) (hD : D.Countable)
    (hDY : D ⊆ Y) (A : Set D) : IsGδ (restore Y D A) := by
  have he : restore Y D A = Y \ (D \ Subtype.val '' A) := by
    ext x
    simp only [restore, mem_union, mem_sdiff]
    constructor
    · rintro (h | h)
      · exact ⟨h.1, fun h' ↦ h.2 h'.1⟩
      · exact ⟨hDY (by obtain ⟨d, _, rfl⟩ := h; exact d.property), fun h' ↦ h'.2 h⟩
    · rintro ⟨hx, hn⟩
      by_cases hd : x ∈ D
      · exact Or.inr (by by_contra ha; exact hn ⟨hd, ha⟩)
      · exact Or.inl ⟨hx, hd⟩
  rw [he]
  exact hY.inter (hD.mono sdiff_subset).isGδ_compl

/-- A finite support always gives a small restoration. -/
theorem small_restore_of_finite {Y D : Set X} (hTD : IsTotallyDisconnected (Y \ D))
    {A : Set D} (hA : A.Finite) : Small (restore Y D A) := by
  refine ⟨Subtype.val '' A, hA.image _, totallyDisconnected_mono hTD ?_⟩
  rintro x ⟨hx, hn⟩
  exact hx.resolve_right hn

variable [PolishSpace X] [BiconnectedSpace X]

omit [PolishSpace X] [BiconnectedSpace X] in
private theorem twoCores_of_countable_intersection_core {C I E : Set X}
    (hC : Good C) (hE : E.Countable) (hEC : E ⊆ C) (hEI : E ⊆ I)
    (hQE : (C \ I).Countable) (htE : IsTotallyDisconnected (C \ E))
    (htI : IsTotallyDisconnected (C ∩ I)) : TwoCores (X := X) := by
  refine ⟨C, hC, E, C \ I, hE, hQE, hEC, sdiff_subset, ?_, htE, ?_⟩
  · exact disjoint_left.mpr fun x hx hxQ ↦ hxQ.2 (hEI hx)
  · apply totallyDisconnected_mono htI
    intro x hx
    exact ⟨hx.1, by by_contra hi; exact hx.2 ⟨hx.1, hi⟩⟩

/-- Failure of intersection closure of large restorations supplies two disjoint cores. -/
theorem twoCores_of_small_inter {Y D : Set X} (hY : Good Y) (hD : D.Countable)
    (hDY : D ⊆ Y) {A B : Set D}
    (hA : ¬Small (restore Y D A)) (hB : ¬Small (restore Y D B))
    (hAB : Small (restore Y D (A ∩ B))) : TwoCores (X := X) := by
  obtain ⟨C₀, hC₀A, hC₀⟩ := exists_good_component (isGδ_restore hY.1 hD hDY A) hA
  obtain ⟨C₁, hC₁B, hC₁⟩ := exists_good_component (isGδ_restore hY.1 hD hDY B) hB
  obtain ⟨F, hF, hFt⟩ := hAB
  have hG₀ := hC₀.diff_finite hF
  have hG₁ := hC₁.diff_finite hF
  let : PolishSpace ↥(C₀ \ F) := hG₀.1.polishSpace
  let : PolishSpace ↥(C₁ \ F) := hG₁.1.polishSpace
  obtain ⟨E, hE, hEC, htE⟩ :=
    exists_countable_dispersion_subset_inter_of_polish_biconnected hG₀.2.1 hG₁.2.1
  have hEI : E ⊆ restore Y D (A ∩ B) := by
    rw [restore_inter]
    exact fun x hx ↦ ⟨hC₀A (hEC hx).1.1, hC₁B (hEC hx).2.1⟩
  have helper {C : Set X} (hC : Good C) (hCY : C ⊆ Y) (hCF : C ⊆ Fᶜ)
      (hEC' : E ⊆ C) (ht : IsTotallyDisconnected (C \ E)) : TwoCores (X := X) := by
    apply twoCores_of_countable_intersection_core hC hE hEC' hEI
    · apply hD.mono
      exact (sdiff_subset_sdiff_left hCY).trans (diff_restore_subset _ _ _)
    · exact ht
    · apply totallyDisconnected_mono hFt
      exact fun x hx ↦ ⟨hx.2, hCF hx.1⟩
  rcases htE with ht | ht
  · exact helper hG₀ (sdiff_subset.trans (hC₀A.trans (restore_subset hDY A)))
      (fun _ hx ↦ hx.2) (fun _ hx ↦ (hEC hx).1) ht
  · exact helper hG₁ (sdiff_subset.trans (hC₁B.trans (restore_subset hDY B)))
      (fun _ hx ↦ hx.2) (fun _ hx ↦ (hEC hx).2) ht

/-- If both complementary restorations are small, a finite puncture has two cores. -/
theorem twoCores_of_small_compl {Y D : Set X} (hY : Good Y) (hD : D.Countable)
    (hDY : D ⊆ Y) {A : Set D}
    (hA : Small (restore Y D A)) (hB : Small (restore Y D Aᶜ)) : TwoCores (X := X) := by
  obtain ⟨F, hF, hFt⟩ := hA
  obtain ⟨G, hG, hGt⟩ := hB
  let C := Y \ (F ∪ G)
  have hC : Good C := hY.diff_finite (hF.union hG)
  let D₀ := C \ restore Y D A
  let D₁ := C \ restore Y D Aᶜ
  have hcount (B : Set D) : (C \ restore Y D B).Countable :=
    hD.mono ((sdiff_subset_sdiff_left sdiff_subset).trans (diff_restore_subset _ _ _))
  refine ⟨C, hC, D₀, D₁, hcount A, hcount Aᶜ, sdiff_subset, sdiff_subset, ?_, ?_, ?_⟩
  · apply disjoint_left.mpr
    intro x hx₀ hx₁
    have hxY : x ∈ Y := hx₀.1.1
    rw [← restore_union_compl hDY A] at hxY
    exact hxY.elim hx₀.2 hx₁.2
  · apply totallyDisconnected_mono hFt
    intro x hx
    exact ⟨by by_contra hn; exact hx.2 ⟨hx.1, hn⟩,
      fun hf ↦ hx.1.2 (Or.inl hf)⟩
  · apply totallyDisconnected_mono hGt
    intro x hx
    exact ⟨by by_contra hn; exact hx.2 ⟨hx.1, hn⟩,
      fun hg ↦ hx.1.2 (Or.inr hg)⟩

/-- In the absence of two cores, nonsmall restorations form an ultrafilter. -/
theorem exists_restoration_ultrafilter (hno : ¬TwoCores (X := X))
    {Y D : Set X} (hY : Good Y) (hD : D.Countable) (hDY : D ⊆ Y)
    (hTD : IsTotallyDisconnected (Y \ D)) :
    ∃ U : Ultrafilter D, (U : Filter D) ≤ Filter.cofinite ∧
      ∀ A : Set D, A ∈ U ↔ ¬Small (restore Y D A) := by
  classical
  let L : Filter D :=
    { sets := {A | ¬Small (restore Y D A)}
      univ_sets := by simpa only [mem_ofPred_eq, restore_univ hDY] using hY.2.2
      sets_of_superset := fun hAB hBC hC ↦ hAB (hC.mono (restore_mono _ _ hBC))
      inter_sets := fun hA hB hAB ↦ hno (twoCores_of_small_inter hY hD hDY hA hB hAB) }
  have hcomp (A : Set D) : Aᶜ ∉ L ↔ A ∈ L := by
    change (¬¬Small (restore Y D Aᶜ)) ↔ ¬Small (restore Y D A)
    rw [not_not]
    constructor
    · exact fun hAc hA ↦ hno (twoCores_of_small_compl hY hD hDY hA hAc)
    · intro hA
      by_contra hAc
      have hi : ∅ ∈ L := by simpa using L.inter_sets hA hAc
      exact hi (by simpa using small_of_totallyDisconnected hTD)
  let U := Ultrafilter.ofComplNotMemIff L hcomp
  refine ⟨U, ?_, fun _ ↦ Iff.rfl⟩
  apply Filter.le_cofinite_iff_compl_singleton_mem.mpr
  intro d
  apply Ultrafilter.compl_mem_iff_notMem.mpr
  change ¬¬Small (restore Y D {d})
  exact not_not.mpr (small_restore_of_finite hTD (finite_singleton d))

end TopologyByExample.Conj5Restoration
