/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Conj5RestorationFilter

/-!
# A common dispersion point for small restorations

When the nonsmall restorations form an ultrafilter, all small restorations
are dispersed by the same deletion of at most one point. This makes total
disconnectedness itself the exact complement of ultrafilter membership.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Restoration

variable {X : Type*} [TopologicalSpace X]

/-- The ambient formulation of uniqueness of a dispersion point. -/
theorem dispersionPoint_unique_in [T1Space X] {C : Set X}
    (hCc : IsPreconnected C) (hCn : C.Nontrivial) {p q : X}
    (hpC : p ∈ C) (hqC : q ∈ C)
    (hp : IsTotallyDisconnected (C \ {p}))
    (hq : IsTotallyDisconnected (C \ {q})) : p = q := by
  let : PreconnectedSpace C := isPreconnected_iff_preconnectedSpace.mp hCc
  let : Nontrivial C := hCn.coe_sort
  have helper {r : X} (hrC : r ∈ C) (hr : IsTotallyDisconnected (C \ {r})) :
      IsTotallyDisconnected ({(⟨r, hrC⟩ : C)}ᶜ : Set C) := by
    apply IsEmbedding.subtypeVal.isTotallyDisconnected_image.mp
    apply totallyDisconnected_mono hr
    rintro x ⟨y, hy, rfl⟩
    exact ⟨y.property, fun h ↦ hy (Subtype.ext h)⟩
  exact congrArg Subtype.val
    (dispersion_point_unique_of_t1_nontrivial_preconnected (helper hpC hp) (helper hqC hq))

/-- A dispersion point of a larger set lies in each nontrivial connected subset. -/
theorem dispersionPoint_mem_of_nontrivial {Y C : Set X} {p : X}
    (hp : IsTotallyDisconnected (Y \ {p})) (hCY : C ⊆ Y)
    (hCc : IsPreconnected C) (hCn : C.Nontrivial) : p ∈ C := by
  by_contra hn
  apply hCn.not_subsingleton
  apply hp C _ hCc
  exact fun x hx ↦ ⟨hCY hx, fun he ↦ hn (he ▸ hx)⟩

/-- Two nontrivial connected subsets of a biconnected space meet. -/
theorem nonempty_inter_of_preconnected_nontrivial [BiconnectedSpace X] {C E : Set X}
    (hCc : IsPreconnected C) (hEc : IsPreconnected E)
    (hCn : C.Nontrivial) (hEn : E.Nontrivial) : (C ∩ E).Nonempty := by
  by_contra hn
  have hd := disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp hn)
  exact (BiconnectedSpace.subsingleton_or_subsingleton hCc hEc hd).elim
    hCn.not_subsingleton hEn.not_subsingleton

/-- Small supports are closed under union when nonsmall supports form an ultrafilter. -/
theorem small_restore_union {Y D : Set X} (U : Ultrafilter D)
    (hU : ∀ A : Set D, A ∈ U ↔ ¬Small (restore Y D A)) {A B : Set D}
    (hA : Small (restore Y D A)) (hB : Small (restore Y D B)) :
    Small (restore Y D (A ∪ B)) := by
  by_contra hn
  have hu := Ultrafilter.union_mem_iff.mp ((hU _).mpr hn)
  exact hu.elim (fun h ↦ (hU _).mp h hA) (fun h ↦ (hU _).mp h hB)

/-- One deletion simultaneously disperses every small restoration. -/
theorem exists_common_dispersion_deletion [T1Space X] [BiconnectedSpace X]
    {Y D : Set X} (hDY : D ⊆ Y) (U : Ultrafilter D)
    (hU : ∀ A : Set D, A ∈ U ↔ ¬Small (restore Y D A)) :
    ∃ F : Set X, F ⊆ Y ∧ F.Subsingleton ∧
      ∀ A : Set D, Small (restore Y D A) → IsTotallyDisconnected (restore Y D A \ F) := by
  classical
  by_cases hall : ∀ A : Set D, Small (restore Y D A) → IsTotallyDisconnected (restore Y D A)
  · exact ⟨∅, empty_subset _, subsingleton_empty, fun A hA ↦ by simpa using hall A hA⟩
  push Not at hall
  obtain ⟨A, hAs, hAt⟩ := hall
  obtain ⟨C, hCA, hCc, hCn, _, _⟩ := exists_maximal_component hAt
  obtain ⟨p, hpC, hp⟩ := (hasDispersionPoint_iff_exists hCc).mp
    (hasDispersionPoint_of_small hCc hCn (hAs.mono hCA))
  refine ⟨{p}, singleton_subset_iff.mpr (restore_subset hDY A (hCA hpC)),
    subsingleton_singleton, ?_⟩
  intro B hBs E hEB hEc
  by_contra hn
  have hEn : E.Nontrivial := Set.not_subsingleton_iff.mp hn
  have hEU : E ⊆ restore Y D B := hEB.trans sdiff_subset
  have hCEc : IsPreconnected (C ∪ E) :=
    IsPreconnected.union' (nonempty_inter_of_preconnected_nontrivial hCc hEc hCn hEn) hCc hEc
  have hCEs : Small (C ∪ E) := by
    apply (small_restore_union U hU hAs hBs).mono
    rw [restore_union]
    exact union_subset_union hCA hEU
  obtain ⟨q, _, hq⟩ := (hasDispersionPoint_iff_exists hCEc).mp
    (hasDispersionPoint_of_small hCEc (hCn.mono subset_union_left) hCEs)
  have hqC := dispersionPoint_mem_of_nontrivial hq subset_union_left hCc hCn
  have hpq : p = q := dispersionPoint_unique_in hCc hCn hpC hqC hp
    (totallyDisconnected_mono hq (sdiff_subset_sdiff_left subset_union_left))
  have hqE := dispersionPoint_mem_of_nontrivial hq subset_union_right hEc hEn
  exact (hEB hqE).2 (hpq.symm)

/-- View a subset of a punctured core as a subset of the original core. -/
@[expose] def oldSupport (D F : Set X) (A : Set ↥(D \ F)) : Set D :=
  (fun d : ↥(D \ F) ↦ (⟨d.val, d.property.1⟩ : D)) '' A

omit [TopologicalSpace X] in
/-- Puncturing commutes with restoration using the corresponding old support. -/
theorem restore_diff_eq (Y D F : Set X) (A : Set ↥(D \ F)) :
    restore (Y \ F) (D \ F) A = restore Y D (oldSupport D F A) \ F := by
  ext x
  simp only [restore, oldSupport, mem_union, mem_sdiff, mem_image]
  constructor
  · rintro (⟨⟨hy, hf⟩, hd⟩ | ⟨a, ha, rfl⟩)
    · exact ⟨Or.inl ⟨hy, fun h ↦ hd ⟨h, hf⟩⟩, hf⟩
    · exact ⟨Or.inr ⟨⟨a.val, a.property.1⟩, ⟨a, ha, rfl⟩, rfl⟩, a.property.2⟩
  · rintro ⟨h | ⟨d, ⟨a, ha, had⟩, hdx⟩, hf⟩
    · exact Or.inl ⟨⟨h.1, hf⟩, fun hd ↦ h.2 hd.1⟩
    · exact Or.inr ⟨a, ha, (congrArg Subtype.val had).trans hdx⟩

/-- Unless two cores occur, one puncture makes total disconnectedness exactly smallness. -/
theorem exists_exact_restoration_ultrafilter [PolishSpace X] [BiconnectedSpace X]
    (hno : ¬TwoCores (X := X)) {Y D : Set X}
    (hY : Good Y) (hD : D.Countable) (hDY : D ⊆ Y)
    (hTD : IsTotallyDisconnected (Y \ D)) :
    ∃ F : Set X, F ⊆ Y ∧ F.Subsingleton ∧ Good (Y \ F) ∧
      ∃ U : Ultrafilter ↥(D \ F), (U : Filter ↥(D \ F)) ≤ Filter.cofinite ∧
        (∀ A : Set ↥(D \ F), A ∈ U ↔ ¬Small (restore (Y \ F) (D \ F) A)) ∧
        ∀ A : Set ↥(D \ F), IsTotallyDisconnected (restore (Y \ F) (D \ F) A) ↔ A ∉ U := by
  obtain ⟨U, _, hU⟩ := exists_restoration_ultrafilter hno hY hD hDY hTD
  obtain ⟨F, hFY, hF, hFt⟩ := exists_common_dispersion_deletion hDY U hU
  have hYF := hY.diff_finite hF.finite
  have hDFY : D \ F ⊆ Y \ F := sdiff_subset_sdiff_left hDY
  have hTDF : IsTotallyDisconnected ((Y \ F) \ (D \ F)) := by
    apply totallyDisconnected_mono hTD
    exact fun x hx ↦ ⟨hx.1.1, fun hd ↦ hx.2 ⟨hd, hx.1.2⟩⟩
  obtain ⟨V, hVfree, hV⟩ := exists_restoration_ultrafilter hno hYF (hD.mono sdiff_subset) hDFY hTDF
  refine ⟨F, hFY, hF, hYF, V, hVfree, hV, ?_⟩
  intro A
  rw [hV, not_not]
  constructor
  · exact small_of_totallyDisconnected
  · intro hs
    rw [restore_diff_eq] at hs ⊢
    exact hFt _ ((small_diff_finite_iff hF.finite).mp hs)

end TopologyByExample.Conj5Restoration
