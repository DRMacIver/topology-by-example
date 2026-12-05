/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.18: cardinalities of finite subsets and finite sequences of an infinite ordinal

For an infinite ordinal `α`, meaning `ω ≤ α`, the ordinal read as the set `Set.Iio α` has the same
cardinality as the family of its finite subsets, as the family of its finite lists without
repetitions, and as the family of all its finite lists. The families are the glossary's `finSets`,
`injFiniteSeqs` and `finiteSeqs` applied to `Set.Iio α`, and cardinalities are `Cardinal.mk`. The
three equalities are stated as three theorems, and the existence of an injection from the finite
sequences into `α` is stated as a fourth.

The second sentence of the item asks for one class function, defined uniformly for all infinite
ordinals, whose restriction to each `{α} × seq(α)` induces an injection into `α`. The uniform
choice of these injections is a deferred statement (class DEFERRED_CHOICE: with choice, a
pointwise injection can be picked for each ordinal separately, so the uniformity is not a
mathematical content of the Lean). No such uniform function appears in this file. The pointwise injection that the
uniform function would supply is stated as `exists_injective_finiteSeqs_Iio`.

No hypothesis is added and no glossary notion drops a condition that this item uses. The proofs
do not follow the book's construction of an injection of the finite sequences into `α` through the
Cantor normal form. They use cardinal arithmetic instead: for an infinite set `A`, the lists over
`A` have the cardinality of `A`, and the finite sets and the repetition-free lists are squeezed
between `A` and the lists. This gives the same cardinal equalities and the same pointwise
injection.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- The ordinal `α` read as a set is infinite when `ω ≤ α`: the natural numbers, read as ordinals,
are distinct members of `Set.Iio α`. -/
private theorem infinite_Iio_of_omega0_le {α : Ordinal.{u}} (hα : Ordinal.omega0 ≤ α) :
    Infinite (Set.Iio α) := by
  refine Infinite.of_injective (fun n : ℕ => (⟨(n : Ordinal.{u}), ?_⟩ : Set.Iio α)) ?_
  · exact lt_of_lt_of_le (Ordinal.natCast_lt_omega0 n) hα
  · intro m n h
    have := congrArg Subtype.val h
    exact Nat.cast_injective this

/-- Pairing a list with its membership proofs and then forgetting the proofs gives back the list. -/
private theorem map_val_pmap_mk (A : Set Ordinal.{u}) :
    ∀ (l : List Ordinal.{u}) (hl : ∀ a ∈ l, a ∈ A),
      (List.pmap (fun a h => (⟨a, h⟩ : A)) l hl).map Subtype.val = l := by
  intro l
  induction l with
  | nil => intro _; rfl
  | cons a l ih =>
    intro hl
    simp only [List.pmap, List.map_cons, ih]

/-- For an infinite set `A` of ordinals, the family of finite lists with terms in `A` has no more
elements than `A`: the lists over `A` have the cardinality of `A`, and every finite list in the
family is the image of one of them. -/
private theorem card_finiteSeqs_le (A : Set Ordinal.{u}) [Infinite A] :
    Cardinal.mk (finiteSeqs A) ≤ Cardinal.mk A := by
  have hsurj : Function.Surjective
      (fun l : List A => (⟨l.map Subtype.val, fun a ha => by
        obtain ⟨b, _, rfl⟩ := List.mem_map.1 ha
        exact b.2⟩ : finiteSeqs A)) := by
    rintro ⟨l, hl⟩
    refine ⟨List.pmap (fun a h => (⟨a, h⟩ : A)) l hl, ?_⟩
    exact Subtype.ext (map_val_pmap_mk A l hl)
  calc Cardinal.mk (finiteSeqs A) ≤ Cardinal.mk (List A) := Cardinal.mk_le_of_surjective hsurj
    _ = Cardinal.mk A := Cardinal.mk_list_eq_mk A

/-- Repetition-free lists are finite lists, so the family of repetition-free lists over `A` is no
larger than the family of all finite lists over `A`. -/
private theorem card_injFiniteSeqs_le_finiteSeqs (A : Set Ordinal.{u}) :
    Cardinal.mk (injFiniteSeqs A) ≤ Cardinal.mk (finiteSeqs A) :=
  Cardinal.mk_le_mk_of_subset (s := injFiniteSeqs A) (t := finiteSeqs A) fun _ hl => hl.1

/-- Each finite set inside `A` gives a repetition-free list inside `A`, namely a listing of its
elements, and distinct finite sets give distinct listings. So the family of finite sets is no larger
than the family of repetition-free lists. -/
private theorem card_finSets_le_injFiniteSeqs (A : Set Ordinal.{u}) :
    Cardinal.mk (finSets A) ≤ Cardinal.mk (injFiniteSeqs A) := by
  refine Cardinal.mk_le_of_injective (f := fun s : finSets A =>
    (⟨s.1.toList, fun a ha => s.2 (Finset.mem_coe.2 (Finset.mem_toList.1 ha)),
      Finset.nodup_toList s.1⟩ : injFiniteSeqs A)) ?_
  intro s t h
  have hl : s.1.toList = t.1.toList := congrArg (fun x => x.1) h
  apply Subtype.ext
  apply Finset.ext
  intro a
  rw [← Finset.mem_toList, ← Finset.mem_toList, hl]

/-- Each point of `A` gives a singleton finite set inside `A`, and distinct points give distinct
singletons, so `A` is no larger than the family of finite sets. -/
private theorem card_le_finSets (A : Set Ordinal.{u}) :
    Cardinal.mk A ≤ Cardinal.mk (finSets A) := by
  refine Cardinal.mk_le_of_injective (f := fun x : A =>
    (⟨{x.1}, fun a ha => ?_⟩ : finSets A)) ?_
  · rw [Finset.mem_coe, Finset.mem_singleton] at ha
    rw [ha]
    exact x.2
  · intro x y h
    have := congrArg (fun z => z.1) h
    exact Subtype.ext (Finset.singleton_inj.1 this)

/-- Halbeisen 5.18. For an infinite ordinal `α`, the cardinality of `α` equals the cardinality of
the family of its finite subsets. -/
theorem card_Iio_eq_card_finSets {α : Ordinal.{u}} (hα : Ordinal.omega0 ≤ α) :
    Cardinal.mk (Set.Iio α) = Cardinal.mk (finSets (Set.Iio α)) := by
  have := infinite_Iio_of_omega0_le hα
  refine le_antisymm (card_le_finSets _) ?_
  exact (card_finSets_le_injFiniteSeqs _).trans
    ((card_injFiniteSeqs_le_finiteSeqs _).trans (card_finiteSeqs_le _))

/-- Halbeisen 5.18. For an infinite ordinal `α`, the cardinality of the family of its finite subsets
equals the cardinality of the family of its finite sequences without repetitions. -/
theorem card_finSets_eq_card_injFiniteSeqs_Iio {α : Ordinal.{u}} (hα : Ordinal.omega0 ≤ α) :
    Cardinal.mk (finSets (Set.Iio α)) = Cardinal.mk (injFiniteSeqs (Set.Iio α)) := by
  have := infinite_Iio_of_omega0_le hα
  refine le_antisymm (card_finSets_le_injFiniteSeqs _) ?_
  exact ((card_injFiniteSeqs_le_finiteSeqs _).trans (card_finiteSeqs_le _)).trans
    (card_le_finSets _)

/-- Halbeisen 5.18. For an infinite ordinal `α`, the cardinality of the family of finite sequences
without repetitions over `α` equals the cardinality of the family of all finite sequences over `α`. -/
theorem card_injFiniteSeqs_eq_card_finiteSeqs_Iio {α : Ordinal.{u}} (hα : Ordinal.omega0 ≤ α) :
    Cardinal.mk (injFiniteSeqs (Set.Iio α)) = Cardinal.mk (finiteSeqs (Set.Iio α)) := by
  have := infinite_Iio_of_omega0_le hα
  refine le_antisymm (card_injFiniteSeqs_le_finiteSeqs _) ?_
  exact (card_finiteSeqs_le _).trans ((card_le_finSets _).trans (card_finSets_le_injFiniteSeqs _))

/-- Halbeisen 5.18 (pointwise form of the injection statement). For an infinite ordinal `α`, there is
an injection from the family of finite sequences over `α` into `α`. -/
theorem exists_injective_finiteSeqs_Iio {α : Ordinal.{u}} (hα : Ordinal.omega0 ≤ α) :
    ∃ f : finiteSeqs (Set.Iio α) → Set.Iio α, Function.Injective f := by
  have := infinite_Iio_of_omega0_le hα
  obtain ⟨e⟩ := (Cardinal.le_def (finiteSeqs (Set.Iio α)) (Set.Iio α)).1
    (card_finiteSeqs_le (Set.Iio α))
  exact ⟨e, e.injective⟩

end Halbeisen
