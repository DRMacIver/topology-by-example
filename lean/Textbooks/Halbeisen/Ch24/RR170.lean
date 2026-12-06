/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch24

/-!
# Halbeisen, Related Result 170: n-Silver forcing

This file records the claims of the Related Result that defines the `n`-Silver forcing for `n ≥ 2`
and remarks that the case `n = 2` is Silver forcing. A condition of the `n`-Silver poset is a partial
map from `ω` to `n` whose undefined points form an infinite set; the conditions are ordered by
extension. The glossary has no notion for this family, so it is the local definition `NSilver`, built
from the glossary's `optDom` (the set of points where a partial map is defined) and carrying the order
of extension. The definition makes sense for every number `n`; the Related Result only uses `n = 2`.
The book's remark that the two posets are the same is rendered as an order isomorphism that leaves
every partial map unchanged: the two Lean types are distinct subtypes of the same type of partial maps,
so the remark says that they have the same elements and the same order.

The remaining two sentences of the Related Result are not stated: the notion of a generic real is
defined through a generic filter over a model, and the claim about countable support iterations is a
statement about iterated forcing that the glossary does not yet cover. Nothing here is proved in this
formalization.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

-- LOCAL DEF
/-- Halbeisen, Related Result 170 (local notion). The set of points where a partial map from `ω` to
`Fin n` is defined. The glossary's `optDom` is only for maps to `Fin 2`, so this is its version for every
`n`. -/
def optDomFin {n : ℕ} (p : ℕ → Option (Fin n)) : Set ℕ :=
  {k | (p k).isSome}

-- LOCAL DEF
/-- Halbeisen, Related Result 170 (local notion). The type of the `n`-Silver conditions: partial maps
from `ω` to `n` (values in `Fin n`) whose set of undefined points is infinite. -/
def NSilver (n : ℕ) : Type :=
  {p : ℕ → Option (Fin n) // Set.Infinite (optDomFin p)ᶜ}

/-- Halbeisen, Related Result 170 (local notion). The order on the `n`-Silver conditions: `p ≤ q` when
`q` extends `p`, that is, every value that `p` takes is also taken by `q`. This is the order of the
Related Result, under which a stronger condition is the larger one. -/
instance NSilver.instPartialOrder (n : ℕ) : PartialOrder (NSilver n) where
  le p q := ∀ (k : ℕ) (i : Fin n), p.1 k = some i → q.1 k = some i
  le_refl _ := fun _ _ h => h
  le_trans _ _ _ hpq hqr := fun k i h => hqr k i (hpq k i h)
  le_antisymm p q hpq hqp := by
    apply Subtype.ext
    funext k
    cases hp : p.1 k with
    | none =>
      cases hq : q.1 k with
      | none => rfl
      | some j =>
        have h := hqp k j hq
        rw [hp] at h
        simp at h
    | some i => exact (hpq k i hp).symm

/-- Halbeisen, Related Result 170. Reading of the remark that the 2-Silver forcing is the same as Silver
forcing: there is an isomorphism of partial orders between them that sends each partial map to itself.
The claim concerns `n = 2` only. -/
def RelatedResult.nSilver_two_orderIso_silverForcing : Prop :=
  ∃ e : NSilver 2 ≃o silverForcing, ∀ p : NSilver 2, (e p).1 = p.1

end Halbeisen
