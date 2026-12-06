/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22
import Halbeisen.Ch22.I22_3

/-!
# Halbeisen 22.S.meagre_ideal: the meagre sets of the Baire space form an ideal covering it by c sets

The item makes several claims about the family `meagreSets` of meagre subsets of the Baire space `ℕ → ℕ`, the
glossary's `IsBaireMeagre` family. The first two say that subsets of meagre sets are meagre and that countable
unions of meagre sets are meagre; from these the item concludes that the family is an ideal on the power set of
the Baire space, stated with Chapter 6's notion of an ideal of a Boolean algebra (which also asks that the whole
space is not in the family). The third says that the whole space is
not meagre; the book derives this from the Baire Category Theorem 22.3, which is imported here from that item's
file for the proof of the statement. The fourth says that every singleton is meagre,
and the fifth says that the whole space is covered by `𝔠` meagre sets. The glossary notions used are
`IsBaireMeagre`, `meagreSets`, `IsBooleanIdeal` and `Cardinal.continuum`; no notion used here drops a condition
the item relies on. Each claim is a separate theorem.

The fifth claim is read as a covering family of exactly `𝔠` meagre sets, the reading the book's singleton
argument provides. The weaker reading, a covering family of at most `𝔠` meagre sets, is a consequence of it, so
the strong form is the one stated. No degenerate-case hypothesis is added.

Not formalized: none. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- A meagre set of the Baire space in the book's containment form is meagre in Mathlib's sense. -/
private theorem isMeagre_of_isBaireMeagre {A : Set (ℕ → ℕ)} (h : IsBaireMeagre A) : IsMeagre A :=
  (isMeagreSet_iff A).1 ((isBaireMeagre_iff_isMeagreSet A).1 h)

/-- Mathlib's meagre sets of the Baire space are meagre in the book's containment form. -/
private theorem isBaireMeagre_of_isMeagre {A : Set (ℕ → ℕ)} (h : IsMeagre A) : IsBaireMeagre A :=
  (isBaireMeagre_iff_isMeagreSet A).2 ((isMeagreSet_iff A).2 h)

/-- The singleton `{f}` of the Baire space is not open: a neighbourhood of `f` in the product topology
restricts only finitely many coordinates, so changing a coordinate beyond them gives another point of it. -/
private theorem not_isOpen_singleton_baire (f : ℕ → ℕ) : ¬ IsOpen ({f} : Set (ℕ → ℕ)) := by
  intro h
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 h f rfl
  set N : ℕ := I.sup id + 1 with hN
  set g : ℕ → ℕ := Function.update f N (f N + 1) with hg
  have hmem : g ∈ (I : Set ℕ).pi u := by
    intro a ha
    have haN : a < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) ha)
    have hga : g a = f a := Function.update_of_ne (ne_of_lt haN) _ _
    rw [hga]
    exact (hu a ha).2
  have hgf : g = f := hsub hmem
  have hN' : g N = f N := congrFun hgf N
  rw [hg, Function.update_self] at hN'
  omega

/-- The interior of the singleton `{f}` of the Baire space is empty. -/
private theorem interior_singleton_baire (f : ℕ → ℕ) : interior ({f} : Set (ℕ → ℕ)) = ∅ := by
  by_contra hne
  obtain ⟨g, hg⟩ := Set.ne_empty_iff_nonempty.1 hne
  have hgf : g = f := interior_subset hg
  apply not_isOpen_singleton_baire f
  have heq : interior ({f} : Set (ℕ → ℕ)) = {f} :=
    Set.Subset.antisymm interior_subset fun x hx => by
      rw [Set.mem_singleton_iff.1 hx]
      exact hgf ▸ hg
  rw [← heq]
  exact isOpen_interior

/-- The whole Baire space is not meagre, by the Baire Category Theorem 22.3 (`isDenseSet_compl_of_isBaireMeagre`):
the complement of a meagre set is dense, and the complement of the whole space is empty. -/
private theorem univ_not_mem_meagreSets_aux : (Set.univ : Set (ℕ → ℕ)) ∉ meagreSets := by
  intro h
  have hd : IsDenseSet (Set.univ : Set (ℕ → ℕ))ᶜ := isDenseSet_compl_of_isBaireMeagre h
  rw [compl_univ] at hd
  exact Set.not_nonempty_empty ((isDenseSet_iff _).1 hd).nonempty

/-- Halbeisen 22.S.meagre_ideal. A subset of a meagre subset of the Baire space is meagre. -/
theorem isBaireMeagre_of_subset {A B : Set (ℕ → ℕ)} (hAB : A ⊆ B) (hB : IsBaireMeagre B) :
    IsBaireMeagre A :=
  isBaireMeagre_of_isMeagre (IsMeagre.mono hAB (isMeagre_of_isBaireMeagre hB))

/-- Halbeisen 22.S.meagre_ideal. A countable union of meagre subsets of the Baire space is meagre. -/
theorem isBaireMeagre_sUnion {S : Set (Set (ℕ → ℕ))} (hS : S.Countable)
    (hA : ∀ A ∈ S, IsBaireMeagre A) : IsBaireMeagre (⋃₀ S) := by
  refine isBaireMeagre_of_isMeagre ?_
  rw [Set.sUnion_eq_biUnion]
  exact isMeagre_biUnion hS fun A hA' => isMeagre_of_isBaireMeagre (hA A hA')

/-- Halbeisen 22.S.meagre_ideal. The family `meagreSets` of meagre subsets of the Baire space is an ideal on the
power set of the Baire space, in the sense of Chapter 6 (`IsBooleanIdeal` on the Boolean algebra
`Set (ℕ → ℕ)`; this notion includes that the whole space is not in the family). -/
theorem meagreSets_isIdeal : IsBooleanIdeal meagreSets := by
  refine ⟨⟨∅, isBaireMeagre_of_isMeagre IsMeagre.empty⟩, isBaireMeagre_of_isMeagre IsMeagre.empty,
    univ_not_mem_meagreSets_aux, ?_, ?_⟩
  · intro u hu v hv
    have h := isBaireMeagre_sUnion (S := {u, v}) (Set.toFinite _).countable (by
      rintro A (rfl | rfl)
      · exact hu
      · exact hv)
    rw [Set.sUnion_pair] at h
    exact h
  · intro w u hu
    exact isBaireMeagre_of_subset inter_subset_right hu

/-- Halbeisen 22.S.meagre_ideal. The Baire space is not meagre; this is the Baire Category Theorem 22.3. -/
theorem univ_not_mem_meagreSets : (Set.univ : Set (ℕ → ℕ)) ∉ meagreSets :=
  univ_not_mem_meagreSets_aux

/-- Halbeisen 22.S.meagre_ideal. Every singleton of the Baire space is meagre. -/
theorem singleton_mem_meagreSets (f : ℕ → ℕ) : ({f} : Set (ℕ → ℕ)) ∈ meagreSets := by
  refine isBaireMeagre_of_isMeagre (IsNowhereDense.isMeagre ?_)
  exact (isClosed_singleton.isNowhereDense_iff).2 (interior_singleton_baire f)

/-- Halbeisen 22.S.meagre_ideal. The Baire space can be covered by `𝔠` meagre subsets of itself: there is a
family of exactly `𝔠` meagre sets whose union is the whole space. -/
theorem exists_cover_by_continuum_meagreSets :
    ∃ C : Set (Set (ℕ → ℕ)), C ⊆ meagreSets ∧ ⋃₀ C = Set.univ ∧
      Cardinal.mk C = Cardinal.continuum := by
  refine ⟨Set.range fun f : ℕ → ℕ => ({f} : Set (ℕ → ℕ)), ?_, ?_, ?_⟩
  · rintro _ ⟨f, rfl⟩
    exact singleton_mem_meagreSets f
  · ext x
    simp only [Set.mem_sUnion, Set.mem_range, Set.mem_univ, iff_true]
    exact ⟨{x}, ⟨x, rfl⟩, Set.mem_singleton x⟩
  · have hinj : Function.Injective fun f : ℕ → ℕ => ({f} : Set (ℕ → ℕ)) :=
      fun a b h => Set.singleton_injective h
    have h1 := Cardinal.mk_range_eq_of_injective hinj
    rw [Cardinal.lift_id, Cardinal.lift_id] at h1
    rw [h1, Cardinal.mk_arrow]
    simp [Cardinal.aleph0_power_aleph0]

end Halbeisen
