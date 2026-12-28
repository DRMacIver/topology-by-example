/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.VolterraOnePoint
public import TopologyByExample.Theorems.SmallDiagonalTests
public import TopologyByExample.Theorems.RegularGDeltaSequences
public import TopologyByExample.Theorems.GDeltaProperties

/-!
# Diagonal conditions after adjoining a single point

An open embedding that omits just one Gδ point preserves small diagonals
and Gδ diagonals. For countable closed pseudocharacter we require the
omitted point to be regular Gδ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology OnePoint

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} {p : Y}

/-- A closed subset disjoint from the omitted point inherits a small diagonal.
The test on its square is valid in the ambient space too. -/
private theorem smallDiagonal_closed_test (hf : IsOpenEmbedding f) (hr : range f = {p}ᶜ)
    (h : SmallDiagonal X) {F : Set Y} (hc : IsClosed F) (he : p ∉ F) :
    SmallDiagonal.On ((F ×ˢ F) ∩ (diagonal Y)ᶜ) := by
  have hs : F ⊆ range f := by
    rw [hr]
    rintro y hy (rfl : y = p)
    exact he hy
  have hk : SmallDiagonal F := SmallDiagonal.of_injective
    (continuous_inclusion hs) (inclusion_injective hs)
    ((SmallDiagonal.invariant hf.isEmbedding.toHomeomorph).mp h)
  refine ((SmallDiagonal.iff_on.mp hk).image hc.isClosedEmbedding_subtypeVal).mono ?_
  rintro ⟨x, y⟩ ⟨⟨hx, hy⟩, hxy⟩
  exact ⟨(⟨x, hx⟩, ⟨y, hy⟩), fun he ↦ hxy (congrArg Subtype.val he), rfl⟩

/-- Adjoining a closed Gδ point preserves small diagonals. -/
theorem SmallDiagonal.of_open_extension (hf : IsOpenEmbedding f) (hr : range f = {p}ᶜ)
    (hp : IsGδ ({p} : Set Y)) (h : SmallDiagonal X) : SmallDiagonal Y := by
  have hpc : IsClosed ({p} : Set Y) := by
    rw [← isOpen_compl_iff, ← hr]
    exact hf.isOpen_range
  obtain ⟨U, ho, hu⟩ := hp.eq_iInter_nat
  let F (i : ℕ × ℕ) := (U i.1)ᶜ ∪ (U i.2)ᶜ
  have hc (i : ℕ × ℕ) : IsClosed (F i) :=
    (ho _).isClosed_compl.union (ho _).isClosed_compl
  have he (i : ℕ × ℕ) : p ∉ F i := by
    have hpu : p ∈ ⋂ n, U n := hu ▸ mem_singleton p
    exact not_or.mpr ⟨fun hh ↦ hh (mem_iInter.mp hpu _), fun hh ↦ hh (mem_iInter.mp hpu _)⟩
  have hex (y : Y) (hy : y ≠ p) : ∃ n, y ∉ U n := by
    exact not_forall.mp fun ha ↦ hy (hu.symm ▸ mem_iInter.mpr ha : y ∈ ({p} : Set Y))
  let D (i : ℕ × ℕ) := ((F i ×ˢ F i) ∩ (diagonal Y)ᶜ) ∪
    (F i ×ˢ {p}) ∪ ({p} ×ˢ F i)
  have ht (i : ℕ × ℕ) : SmallDiagonal.On (D i) := by
    refine ((smallDiagonal_closed_test hf hr h (hc i) (he i)).union
      (.of_closed ((hc i).prod hpc) ?_)).union (.of_closed (hpc.prod (hc i)) ?_)
    · rintro ⟨x, y⟩ ⟨hx, (hy : y = p)⟩ (hxy : x = y)
      exact he i ((hxy.trans hy) ▸ hx)
    · rintro ⟨x, y⟩ ⟨(hx : x = p), hy⟩ (hxy : x = y)
      exact he i ((hxy.symm.trans hx) ▸ hy)
  refine SmallDiagonal.iff_on.mpr
    ((SmallDiagonal.On.biUnion (countable_univ (α := ℕ × ℕ)) fun i _ ↦ ht i).mono ?_)
  rintro ⟨x, y⟩ (hxy : x ≠ y)
  by_cases hx : x = p
  · subst x
    obtain ⟨n, hn⟩ := hex y hxy.symm
    exact mem_iUnion₂.mpr ⟨(n, n), trivial, .inr ⟨rfl, .inl hn⟩⟩
  obtain ⟨n, hn⟩ := hex x hx
  by_cases hy : y = p
  · subst y
    exact mem_iUnion₂.mpr ⟨(n, n), trivial, .inl (.inr ⟨.inl hn, rfl⟩)⟩
  obtain ⟨m, hm⟩ := hex y hy
  exact mem_iUnion₂.mpr ⟨(n, m), trivial, .inl (.inl ⟨⟨.inl hn, .inr hm⟩, hxy⟩)⟩

/-- Adjoining a closed Gδ point preserves Gδ diagonals. -/
theorem gdeltaDiagonal_of_open_extension (hf : IsOpenEmbedding f) (hr : range f = {p}ᶜ)
    (hp : IsGδ ({p} : Set Y)) (h : IsGδ (diagonal X)) : IsGδ (diagonal Y) := by
  let g := Prod.map f f
  have hg : IsOpenEmbedding g := hf.prodMap hf
  have hd : diagonal Y = g '' diagonal X ∪ {p} ×ˢ {p} := by
    refine Subset.antisymm ?_ ?_
    · rintro ⟨x, y⟩ (rfl : x = y)
      by_cases he : x = p
      · exact .inr ⟨he, he⟩
      obtain ⟨a, rfl⟩ := show x ∈ range f by rw [hr]; exact he
      exact .inl ⟨(a, a), rfl, rfl⟩
    · rintro _ (⟨a, ha, rfl⟩ | ⟨hx, hy⟩)
      · exact congrArg f ha
      · exact (mem_singleton_iff.mp hx).trans (mem_singleton_iff.mp hy).symm
  rw [hd]
  refine IsGδ.union ?_ ((hp.preimage continuous_fst).inter (hp.preimage continuous_snd))
  obtain ⟨U, hu, he⟩ := h.eq_iInter_nat
  rw [he, hg.injective.injOn.image_iInter_eq]
  exact IsGδ.iInter_of_isOpen fun n ↦ hg.isOpenMap _ (hu n)

/-- A regular Gδ exceptional point permits extending all the other singleton tests. -/
theorem CountableClosedPseudocharacter.of_open_extension (hf : IsOpenEmbedding f)
    (hr : range f = {p}ᶜ) (hp : IsRegularGDelta ({p} : Set Y))
    (h : CountableClosedPseudocharacter X) : CountableClosedPseudocharacter Y := by
  intro y
  by_cases hy : y = p
  · exact hy.symm ▸ hp
  obtain ⟨x, rfl⟩ := show y ∈ range f by rw [hr]; exact hy
  obtain ⟨A, ha, ea⟩ := hp.sequence
  obtain ⟨k, hk⟩ : ∃ k, f x ∉ closure (A k) :=
    not_forall.mp fun hh ↦ hy (ea.subset (mem_iInter.mpr hh))
  obtain ⟨B, hb, eb⟩ := (h x).sequence
  let V (n : ℕ) := f '' B n ∩ (closure (A k))ᶜ
  have hv (n : ℕ) : IsOpen (V n) ∧ {f x} ⊆ V n :=
    ⟨(hf.isOpenMap _ (hb n).1).inter isClosed_closure.isOpen_compl,
      singleton_subset_iff.mpr ⟨mem_image_of_mem _ ((hb n).2 rfl), hk⟩⟩
  refine ⟨range V, countable_range _, forall_mem_range.mpr hv, Subset.antisymm ?_ ?_⟩
  · intro y hm
    have hall (n : ℕ) : y ∈ closure (V n) := mem_iInter₂.mp hm _ (mem_range_self n)
    have hya : y ∉ A k := closure_minimal
      (show V 0 ⊆ (A k)ᶜ from inter_subset_right.trans (compl_subset_compl.mpr subset_closure))
      (ha k).1.isClosed_compl (hall 0)
    obtain ⟨z, rfl⟩ := show y ∈ range f by
      rw [hr]
      exact fun hh ↦ hya ((ha k).2 hh)
    refine congrArg f (show z = x from eb.subset (mem_iInter.mpr fun n ↦ ?_))
    rw [hf.isEmbedding.closure_eq_preimage_closure_image]
    exact closure_mono inter_subset_left (hall n)
  intro y hy
  refine mem_iInter₂.mpr ?_
  rintro _ ⟨n, rfl⟩
  exact subset_closure ((hv n).2 hy)

/-- The point at infinity is Gδ over a σ-compact KC space. -/
theorem SmallDiagonal.onePoint [KCSpace X] [SigmaCompactSpace X] (h : SmallDiagonal X) :
    SmallDiagonal (OnePoint X) :=
  of_open_extension isOpenEmbedding_coe compl_infty.symm
    (isGδ_infty_iff_sigmaCompact.mpr inferInstance) h

/-- Gδ diagonals pass to the one-point compactification of a σ-compact KC space. -/
theorem gdeltaDiagonal_onePoint [KCSpace X] [SigmaCompactSpace X] (h : IsGδ (diagonal X)) :
    IsGδ (diagonal (OnePoint X)) :=
  gdeltaDiagonal_of_open_extension isOpenEmbedding_coe compl_infty.symm
    (isGδ_infty_iff_sigmaCompact.mpr inferInstance) h

/-- Gδ diagonals restrict to the original space without any separation assumptions. -/
theorem gdeltaDiagonal_of_onePoint (h : IsGδ (diagonal (OnePoint X))) :
    IsGδ (diagonal X) :=
  gdeltaDiagonal_of_injective continuous_coe coe_injective h

/-- A Gδ point at infinity forces σ-compactness in every space. -/
theorem sigmaCompact_of_gdeltaPoints_onePoint (h : ∀ p : OnePoint X, IsGδ ({p} : Set _)) :
    SigmaCompactSpace X := by
  obtain ⟨K, hk, he⟩ := isGδ_infty_iff.mp (h ∞)
  exact SigmaCompactSpace_iff_exists_compact_covering.mpr ⟨K, fun n ↦ (hk n).2, he⟩

end TopologyByExample
