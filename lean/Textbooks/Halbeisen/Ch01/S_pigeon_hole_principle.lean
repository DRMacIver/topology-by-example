/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch01

/-!
# Halbeisen 1.S.pigeon_hole_principle: the finite Pigeon-Hole Principle

The item states the finite pigeon-hole principle in two forms. The first is stated for a finite set `S` of
objects of an arbitrary type, coloured by a total function into `Fin n`, and asserts that more than `n`
members of `S` force two distinct members to share a colour. The second is the same fact with pigeons
`Fin (n + 1)` and holes `Fin n`; it is the special case of the first with `S` the whole of `Fin (n + 1)`, and is
stated separately as the book's opening form. Colourings are total, and only their values on `S` matter.
No glossary notion is used beyond the chapter's conventions; the statements use Mathlib's `Finset.card`
and `Fin`. The item's infinite form, which is not part of this item, is not stated here.

Degenerate cases: the statements need no added hypothesis. For `n = 0` both claims are vacuous, since no
function into `Fin 0` exists from a nonempty domain.

Mathlib counterpart: `Finset.exists_ne_map_eq_of_card_lt_of_maps_to`, and its `Fintype` version
`Fintype.exists_ne_map_eq_of_card_lt`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 1.S.pigeon_hole_principle. If a finite set `S` has more than `n` members and each member
receives one of `n` colours, then two distinct members of `S` receive the same colour. -/
theorem pigeon_hole_colouring {α : Type u} (S : Finset α) (n : ℕ) (c : α → Fin n)
    (hmn : n < S.card) :
    ∃ x ∈ S, ∃ y ∈ S, x ≠ y ∧ c x = c y :=
  Finset.exists_ne_map_eq_of_card_lt_of_maps_to (t := Finset.univ) (by simpa using hmn)
    (fun _ _ => Finset.mem_univ _)

/-- Halbeisen 1.S.pigeon_hole_principle. If `n + 1` pigeons each occupy one of `n` holes, then two distinct
pigeons occupy the same hole. -/
theorem pigeon_hole_pigeons (n : ℕ) (f : Fin (n + 1) → Fin n) :
    ∃ i j : Fin (n + 1), i ≠ j ∧ f i = f j :=
  Fintype.exists_ne_map_eq_of_card_lt f (by simp)

end Halbeisen
