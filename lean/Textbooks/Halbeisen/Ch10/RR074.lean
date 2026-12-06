/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10
import Halbeisen.Ch09.RR063

/-!
# Halbeisen, Related Result 74: the ideal of completely doughnut null sets

This file states the claim of Related Result 74 about the ideal of completely doughnut-null subsets of
`[ω]^ω`, the analogue for doughnuts of the ideal of completely Ramsey-null sets. The item does not restate the
definition of that ideal, so the reading used here is given in `IsCompletelyDoughnutNull`: every doughnut
contains a smaller doughnut that misses the set, the doughnut counterpart of the completely Ramsey-null sets of
Chapter 10 (a reading choice, flagged). The claim is that the equality
of the additivity and covering numbers of the doughnut-null ideal follows from the equality of the tower number
with the minimum of the cofinality of the continuum and the reaping number. The item is cited, not proved. The
open question whether the two numbers are always equal is not stated. The tower number is taken from Related
Result 63, and the reaping number from the Chapter 9 glossary.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF
/-- A set `C ⊆ [ω]^ω` is completely doughnut-null when every doughnut `[a, b]^ω` contains a doughnut
`[a', b']^ω` that misses `C`. Halbeisen, Related Result 74 (the item does not restate the definition; this is
the doughnut counterpart of the completely Ramsey-null sets, with an arbitrary smaller doughnut). -/
def IsCompletelyDoughnutNull (C : Set (Set ℕ)) : Prop :=
  ∀ a b : Set ℕ, IsDoughnutPair a b →
    ∃ a' b' : Set ℕ, IsDoughnutPair a' b' ∧ doughnut a' b' ⊆ doughnut a b ∧ doughnut a' b' ∩ C = ∅

-- LOCAL DEF
/-- The ideal of completely doughnut-null subsets of `[ω]^ω`, the analogue of the ideal of completely Ramsey-null
sets. Halbeisen, Related Result 74. -/
def doughnutNullIdeal : Set (Set (Set ℕ)) :=
  {C | C ⊆ infSubsets (univ : Set ℕ) ∧ IsCompletelyDoughnutNull C}

-- LOCAL DEF
/-- The additivity of the doughnut-null ideal: the least cardinality of a family of members of the ideal
whose union lies outside the ideal. Halbeisen, Related Result 74. Its value is meaningful once such a family
exists. -/
noncomputable def doughnutNullAdditivity : Cardinal.{0} :=
  sInf {κ | ∃ 𝒞 : Set (Set (Set ℕ)), 𝒞 ⊆ doughnutNullIdeal ∧ ⋃₀ 𝒞 ∉ doughnutNullIdeal ∧ #𝒞 = κ}

-- LOCAL DEF
/-- The covering number of the doughnut-null ideal: the least cardinality of a family of members of the ideal
whose union is all of `[ω]^ω`. Halbeisen, Related Result 74. Its value is meaningful once such a family
exists. -/
noncomputable def doughnutNullCovering : Cardinal.{0} :=
  sInf {κ | ∃ 𝒞 : Set (Set (Set ℕ)), 𝒞 ⊆ doughnutNullIdeal ∧ ⋃₀ 𝒞 = infSubsets (univ : Set ℕ) ∧ #𝒞 = κ}

/-- Halbeisen, Related Result 74. If the tower number equals the minimum of the cofinality of the continuum and
the reaping number, then the additivity and the covering number of the completely doughnut-null sets are equal.
The claim is credited to the literature and is not proved here. -/
def RelatedResult.doughnutNull_add_eq_cov_of_towerNumber_eq_min : Prop :=
  towerNumber = min (Ordinal.cof (Cardinal.continuum.{0}).ord) reapingNumber →
    doughnutNullAdditivity = doughnutNullCovering

end Halbeisen
