/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch01

/-!
# Halbeisen 1.S.party_six: the party problem needs at least six guests

The unnumbered claim in the setting of Chapter 1 that the guest list of a party must have at least six
members for the following to be forced: some three guests mutually shook hands on an earlier occasion, or
some three mutually did not. A party of `m` guests is
modelled by `Finset (Fin m)`, and a handshake pattern by a total two-colouring of the pairs of guests (colour
`1` for having shaken hands, colour `0` for not), so that "three mutually" means a three-element set whose pairs
all receive one colour, which is `IsHomogeneous π 2` (Chapter 4's notion, with the infiniteness clause
irrelevant for a finite set). The statement says that no party of fewer than six guests has the property.

The book's remark on the companion question, a five-person version whose exact threshold is unknown and
conjectured to be 43 guests, is an open problem; it is not formalized here (deferred part of class
`NO_FORMAL_CONTENT`).

Proof status: this is the statement stage; the proof is not yet written.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 1.S.party_six. For every party of fewer than six guests there is a two-colouring of the pairs of
guests with no three guests whose pairs all share one colour; so at least six guests must be invited. -/
theorem party_size_at_least_six :
    ∀ m : ℕ, m < 6 → ¬ ∀ π : Finset (Fin m) → Fin 2,
      ∃ H : Finset (Fin m), H.card = 3 ∧ IsHomogeneous π 2 (H : Set (Fin m)) := by
  sorry

end Halbeisen
