/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnSequenceTests
public import TopologyByExample.Spaces.ColumnSequenceExpansions
public import TopologyByExample.Theorems.Collectionwise

/-!
# Collectionwise Hausdorffness and the finite tests

To expand a closed discrete set, separate its finitely many points per
compact column from all the tips. The terms of the sequences that are
in the closed discrete set form a clopen set of isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences.Data

open Set Filter Topology TopologicalSpace Space

variable {I : Type} {A : Data I} {E : Set A.Space}

/-- The intersection of a subset with the union of the compact columns. -/
theorem portions_eq_inter (E : Set A.Space) :
    A.portions (fun n ↦ base n ⁻¹' E) = E ∩ A.bottom := by
  ext p
  cases p <;> simp

/-- The finite test separates the part of a closed discrete set in the
compact columns from all the tips. -/
theorem FiniteTest.separates (h : A.FiniteTest) (hc : IsClosed E) (hd : IsDiscrete E) :
    SeparatedNhds (E ∩ A.bottom) A.tips := by
  rw [← portions_eq_inter]
  exact (A.separated_iff (fun n ↦ (A.finite_section hc hd n).isCompact)).mpr
    (h _ (A.finite_section hc hd))

/-- The isolated terms of a closed discrete set form a clopen set. -/
theorem clopen_terms (hc : IsClosed E) (hd : IsDiscrete E) :
    IsClopen (E \ (A.bottom ∪ A.tips)) := by
  refine ⟨isClosed_of_subset_discrete_closed sdiff_subset hd hc, ?_⟩
  rw [isOpen_iff]
  exact ⟨fun _ _ h ↦ (h.2 (.inl base_mem_bottom)).elim, fun _ h ↦
    (h.2 (.inr tip_mem_tips)).elim⟩

/-- The tips are separated by their entire private sequences. -/
theorem expands_tips (A : Data I) : Expands A.tips := by
  let U : A.Space → Set A.Space
    | .tip i => A.tail i 0
    | _ => ∅
  refine ⟨U, ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨A.isOpen_tail _ _, tip_mem_tail.mpr rfl⟩
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hn
  apply disjoint_left.mpr
  rintro _ (rfl | ⟨m, _, rfl⟩) hp
  · exact hn (congrArg tip (tip_mem_tail.mp hp))
  exact hn (congrArg tip (term_mem_tail.mp hp).1)

/-- The finite tests give pairwise disjoint open neighbourhoods of the
members of every closed discrete subset. -/
theorem FiniteTest.collectionwiseHausdorff (h : A.FiniteTest) :
    CollectionwiseHausdorffSpace A.Space := by
  constructor
  intro E hc hd
  let F := E \ (A.bottom ∪ A.tips)
  have hf : IsClopen F := clopen_terms hc hd
  have he : Expands F := by
    refine ⟨fun p ↦ {p}, fun p hp ↦ ⟨?_, rfl⟩,
      fun _ _ _ _ hn ↦ disjoint_singleton.mpr hn⟩
    cases p with
    | base => exact (hp.2 (.inl base_mem_bottom)).elim
    | tip => exact (hp.2 (.inr tip_mem_tips)).elim
    | term i n => exact A.isOpen_term i n
  have hs : Expands (E ∩ A.bottom ∪ A.tips) :=
    (expands_of_countable (A.bottom_profile.2.mono inter_subset_right)
      (hd.mono inter_subset_left)).union A.expands_tips (h.separates hc hd)
  have sep : SeparatedNhds (E ∩ A.bottom ∪ A.tips) F := by
    refine ⟨Fᶜ, F, hf.compl.isOpen, hf.isOpen, ?_, Subset.rfl, disjoint_compl_left⟩
    rintro p (hp | hp) hn
    · exact hn.2 (.inl hp.2)
    exact hn.2 (.inr hp)
  have ha : Expands E := (hs.union he sep).mono (by dsimp [F]; grind)
  obtain ⟨U, hu, hU⟩ := ha
  exact ⟨fun p ↦ U p.val, fun p ↦ (hu _ p.property).1, fun p ↦ (hu _ p.property).2,
    fun p q hn ↦ hU _ p.property _ q.property (Subtype.val_injective.ne hn)⟩

/-- Separating disjoint pieces of a closed discrete set by the unions
of their open expansions. -/
theorem separated_of_union_discrete {X : Type} [TopologicalSpace X]
    (h : CollectionwiseHausdorffSpace X) {F G : Set X} (hc : IsClosed (F ∪ G))
    (hd : IsDiscrete (F ∪ G)) (hs : Disjoint F G) : SeparatedNhds F G := by
  obtain ⟨U, ho, hu, hp⟩ := h.expand _ hc hd
  let f (p : F) : ↥(F ∪ G) := ⟨p.val, .inl p.property⟩
  let g (p : G) : ↥(F ∪ G) := ⟨p.val, .inr p.property⟩
  refine ⟨⋃ p, U (f p), ⋃ p, U (g p), isOpen_iUnion fun _ ↦ ho _,
    isOpen_iUnion fun _ ↦ ho _, fun p h ↦ mem_iUnion.mpr ⟨⟨p, h⟩, hu _⟩,
    fun p h ↦ mem_iUnion.mpr ⟨⟨p, h⟩, hu _⟩, ?_⟩
  apply disjoint_iUnion_left.mpr
  intro p
  apply disjoint_iUnion_right.mpr
  intro q
  apply hp
  intro h
  have he : p.val = q.val := congrArg Subtype.val h
  exact disjoint_left.mp hs p.property (he.symm ▸ q.property)

/-- Collectionwise Hausdorffness is equivalent to the finite tests. -/
theorem collectionwiseHausdorff_iff (A : Data I) :
    CollectionwiseHausdorffSpace A.Space ↔ A.FiniteTest := by
  refine ⟨fun h D hd ↦ ?_, FiniteTest.collectionwiseHausdorff⟩
  have hc := A.isClosed_portions (fun n ↦ (hd n).isClosed)
  exact (A.separated_iff (fun n ↦ (hd n).isCompact)).mp
    (separated_of_union_discrete h (hc.union A.tips_profile.1)
      ((A.isDiscrete_portions hd).union A.tips_profile.2 hc A.tips_profile.1)
      (A.disjoint_tips D))

end TopologyByExample.ColumnSequences.Data
