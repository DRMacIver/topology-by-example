/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardNovakDouble
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Character and weight in the countable modification of Novák's space

Since the Lindelöf degree reaches the size of the space, only character
can force a larger weight. All three local and global invariants here
are unchanged by doubling the designated point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal

namespace TopologyByExample.Cardinals.Standard

private theorem weight_formula {X : Type} [TopologicalSpace X]
    (hx : #X = 2 ^ 𝔠) (hl : 2 ^ 𝔠 ≤ lindelofDegree X) :
    weight X = max (2 ^ 𝔠) (character X) := by
  refine le_antisymm ((weight_le_max_card_character _).trans ?_)
    (max_le (hl.trans (lindelofDegree_le_weight _)) (character_le_weight _))
  rw [card, hx, max_eq_right (aleph0_le_continuum.trans (cantor _).le)]

theorem tightNovak_weight_eq :
    weight TightNovak.Space = max (2 ^ 𝔠) (character TightNovak.Space) :=
  weight_formula tightNovak_size tightNovak_lindelofDegree

theorem tightNovak_weight : weight TightNovak.Space ≤ 2 ^ (2 ^ 𝔠 : Cardinal) := by
  refine (weight_le_two_pow_card _).trans_eq ?_
  rw [card, tightNovak_size, max_eq_right (aleph0_le_continuum.trans (cantor _).le)]

theorem doubleTightNovak_character_eq :
    character DoubleTightNovak.Space = character TightNovak.Space :=
  double_character

theorem doubleTightNovak_pseudocharacter_eq :
    pseudocharacter DoubleTightNovak.Space = pseudocharacter TightNovak.Space :=
  double_pseudocharacter

theorem doubleTightNovak_weight_eq :
    weight DoubleTightNovak.Space = weight TightNovak.Space := by
  rw [weight_formula doubleTightNovak_size doubleTightNovak_lindelofDegree,
    doubleTightNovak_character_eq, tightNovak_weight_eq]

theorem doubleTightNovak_weight :
    weight DoubleTightNovak.Space ≤ 2 ^ (2 ^ 𝔠 : Cardinal) :=
  doubleTightNovak_weight_eq.trans_le tightNovak_weight

theorem tightNovak_weight_iff :
    weight TightNovak.Space = 2 ^ 𝔠 ↔ character TightNovak.Space ≤ 2 ^ 𝔠 := by
  rw [tightNovak_weight_eq, max_eq_left_iff]

assert_standard_axioms tightNovak_weight_iff
assert_standard_axioms doubleTightNovak_weight

end TopologyByExample.Cardinals.Standard
