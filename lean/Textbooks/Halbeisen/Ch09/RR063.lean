/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen, Related Result 63: the tower number

This file states the claims of Related Result 63 about towers and the tower number `𝔱`. A tower is
a family of infinite subsets of `ω` indexed by an ordinal, whose members are almost decreasing and
which has no pseudo-intersection; the tower number is the least cardinality of such an index type.
The book's definition asks for the equivalence `T_β ⊆* T_α ↔ α < β` for all indices, which is false
for `α = β`; the Lean definition states it for distinct indices, which is the evident intent (see
the docstring of `IsTower`). The claims are stated under the hypothesis that a tower exists, because
the least cardinality of an empty collection is a junk value. The book's historical remark about the status of
`𝔭 < 𝔱` is not a formal claim and is not stated here. The result that `𝔭 = 𝔱` is stated as the book
gives it (credited to Malliaris and Shelah), not proved.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF
/-- A tower of height `o`: a family `T` indexed by the ordinal `o`, whose members are infinite subsets
of `ω`, such that for distinct indices `α` and `β` the set `T β` is almost contained in `T α` exactly
when `α < β`, and which has no pseudo-intersection. Halbeisen, Related Result 63 (the tower). The book
states the equivalence for all indices, which fails when `α = β`; we assume it for distinct indices. -/
def IsTower {o : Ordinal.{0}} (T : o.ToType → Set ℕ) : Prop :=
  (∀ α, T α ∈ infSubsets (Set.univ : Set ℕ)) ∧
    (∀ α β, α ≠ β → (AlmostSubset (T β) (T α) ↔ α < β)) ∧
    ¬ HasPseudoIntersection (Set.range T)

-- LOCAL DEF
/-- Some tower exists, of some ordinal height. Halbeisen, Related Result 63. -/
def HasTower : Prop :=
  ∃ (o : Ordinal.{0}) (T : o.ToType → Set ℕ), IsTower T

-- LOCAL DEF
/-- The tower number: the least cardinality of the index type of a tower. Halbeisen, Related Result 63
(the tower number `𝔱`); its value is meaningful when a tower exists. -/
noncomputable def towerNumber : Cardinal.{0} :=
  sInf {κ | ∃ (o : Ordinal.{0}) (T : o.ToType → Set ℕ), IsTower T ∧ Cardinal.mk o.ToType = κ}

/-- Halbeisen, Related Result 63. Obviously the pseudo-intersection number is at most the tower number:
whenever a tower exists, `𝔭 ≤ 𝔱`. -/
def RelatedResult.pseudoIntersectionNumber_le_towerNumber : Prop :=
  HasTower → pseudoIntersectionNumber ≤ towerNumber

/-- Halbeisen, Related Result 63. The pseudo-intersection number equals the tower number, whenever a
tower exists. The book attributes this equality to Malliaris and Shelah and does not prove it. -/
def RelatedResult.pseudoIntersectionNumber_eq_towerNumber : Prop :=
  HasTower → pseudoIntersectionNumber = towerNumber

end Halbeisen
