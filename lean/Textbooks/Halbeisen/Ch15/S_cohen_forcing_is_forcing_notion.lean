/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch15

/-!
# Halbeisen 15.S.cohen_forcing_is_forcing_notion: the Cohen posets are forcing notions

The item concludes the discussion of the Cohen posets `C_κ`, the posets of finite partial functions
from `κ × ω` to `2`, by asserting that each of them is a forcing notion in the sense of the chapter
glossary: it has a least element, and every condition has two incompatible extensions. The statement
is made for every positive cardinal `κ`, the standing condition under which the book defines `C_κ`,
restored here from the dropped-conditions list of the glossary. The positivity hypothesis is also
what makes the second clause true, since `κ × ω` must be non-empty to provide a new point. The Lean
definition `CohenPoset κ` is the glossary's variant of `FnPoset`, and the theorem is stated about that
named poset.

No part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

universe u

open Classical in
/-- Private helper: the extension of a finite partial function `p` that takes the value `v` at a
point `i` outside its domain. The domain grows by at most `i`, so the result is still finite. -/
private noncomputable def extendAt {I : Type u} (p : FnPoset I (Fin 2)) (i : I) (v : Fin 2)
    (_hi : p.1 i = none) : FnPoset I (Fin 2) :=
  ⟨fun j => if j = i then some v else p.1 j, by
    refine (p.2.union (Set.finite_singleton i)).subset ?_
    intro j hj
    by_cases h : j = i
    · exact Or.inr (Set.mem_singleton_iff.mpr h)
    · left
      have hj' : (p.1 j).isSome = true := by
        simpa [h] using hj
      exact hj'⟩

/-- Private helper: the extension takes the value `v` at the new point. -/
private theorem extendAt_self {I : Type u} (p : FnPoset I (Fin 2)) (i : I) (v : Fin 2)
    (hi : p.1 i = none) : (extendAt p i v hi).1 i = some v := by
  simp [extendAt]

/-- Private helper: the extension agrees with `p` away from the new point. -/
private theorem extendAt_ne {I : Type u} (p : FnPoset I (Fin 2)) (i j : I) (v : Fin 2)
    (hi : p.1 i = none) (hji : j ≠ i) : (extendAt p i v hi).1 j = p.1 j := by
  simp [extendAt, hji]

/-- Private helper: for an infinite index type, the finite partial functions to `Fin 2` form a
forcing notion. The least element is the empty function; a finite function misses some point, and
the two one-point extensions at that point are incompatible. -/
private theorem fnPoset_fin_two_isForcingNotion (I : Type u) [Infinite I] :
    IsForcingNotion (FnPoset I (Fin 2)) := by
  refine ⟨⟨(⟨fun _ => none, by simp⟩ : FnPoset I (Fin 2)), ?_⟩, ?_⟩
  · intro q j hj
    exact absurd rfl hj
  · intro p
    have hex : ∃ i : I, p.1 i = none := by
      by_contra hcon
      simp only [not_exists] at hcon
      have huniv : ({i | (p.1 i).isSome} : Set I) = Set.univ := by
        ext i
        simp only [Set.mem_ofPred_eq, Set.mem_univ, iff_true]
        exact Option.isSome_iff_ne_none.mpr (hcon i)
      have hfin : (Set.univ : Set I).Finite := by
        rw [← huniv]
        exact p.2
      exact (Set.finite_univ_iff.mp hfin).not_infinite inferInstance
    obtain ⟨i, hi⟩ := hex
    refine ⟨extendAt p i 1 hi, extendAt p i 0 hi, ?_, ?_, ?_⟩
    · intro j hj
      have hji : j ≠ i := fun h => by
        subst h
        exact hj hi
      rw [extendAt_ne p i j 1 hi hji]
    · intro j hj
      have hji : j ≠ i := fun h => by
        subst h
        exact hj hi
      rw [extendAt_ne p i j 0 hi hji]
    · rintro ⟨r, h1, h2⟩
      have a := h1 i (by rw [extendAt_self]; exact Option.some_ne_none _)
      have b := h2 i (by rw [extendAt_self]; exact Option.some_ne_none _)
      rw [extendAt_self] at a b
      rw [a] at b
      exact absurd (Option.some.inj b) (by decide)

/-- Halbeisen 15.S.cohen_forcing_is_forcing_notion. For every positive cardinal `κ`, the Cohen
poset `C_κ` is a forcing notion: it has a least element, and every condition has two incompatible
extensions. -/
theorem cohenPoset_isForcingNotion (κ : Cardinal.{u}) (hκ : 0 < κ) :
    IsForcingNotion (CohenPoset κ) := by
  have : Nonempty κ.out := by
    rw [← Cardinal.mk_ne_zero_iff, Cardinal.mk_out]
    exact hκ.ne'
  exact fnPoset_fin_two_isForcingNotion (κ.out × ℕ)

end Halbeisen
