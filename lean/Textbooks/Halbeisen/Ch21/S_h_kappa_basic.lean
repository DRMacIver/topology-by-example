/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch21

/-!
# Halbeisen 21.S.h_kappa_basic: the sets H_κ and their basic description

The item records four facts about the classes `H_κ` of Chapter 21, for an infinite regular cardinal `κ`:
that `H_κ` is transitive; that a set lies in `H_κ` exactly when the cardinality of its transitive closure
is below `κ`, so that `H_κ` contains every set that is hereditarily of cardinality below `κ`; and that the
instances `H_ω` and `H_ω₁` are the hereditarily finite and the hereditarily countable sets. The regularity
of `κ` is the standing hypothesis of the book's definition of `H_κ`, so each statement about an arbitrary
`κ` carries it explicitly, as the glossary's dropped-condition list requires. The instances at `ω` and `ω₁`
use the regularity of those cardinals, which Mathlib provides, so they carry no hypothesis. The notions
"hereditarily finite" and "hereditarily countable" are not in the glossary; they are rendered below by the
cardinality of the transitive closure, which is the form the item uses for hereditary cardinality.

No part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

-- LOCAL DEF

/-- Halbeisen 21.S.h_kappa_basic (local notion). A set is hereditarily finite when its transitive closure
has finite cardinality. new. -/
def IsHereditarilyFinite (x : ZFSet.{u}) : Prop :=
  ZFSet.card (transitiveClosure x) < Cardinal.aleph0

/-- Halbeisen 21.S.h_kappa_basic (local notion). A set is hereditarily countable when its transitive closure
has cardinality at most that of the natural numbers, that is, is finite or countably infinite. new. -/
def IsHereditarilyCountable (x : ZFSet.{u}) : Prop :=
  ZFSet.card (transitiveClosure x) ≤ Cardinal.aleph0

/-- Halbeisen 21.S.h_kappa_basic (transitivity). For an infinite regular cardinal `κ`, every member of a
member of `H_κ` is again a member of `H_κ`. new. -/
theorem hKappa_members_mem_hKappa (κ : Cardinal.{u}) (hκ : κ.IsRegular) (x : ZFSet.{u})
    (hx : x ∈ hKappa κ) : ∀ y ∈ x, y ∈ hKappa κ := by
  sorry

/-- Halbeisen 21.S.h_kappa_basic (membership). For an infinite regular cardinal `κ`, a set `x` lies in
`H_κ` exactly when the cardinality of its transitive closure is below `κ`. new. -/
theorem mem_hKappa_iff_card_transitiveClosure_lt (κ : Cardinal.{u}) (hκ : κ.IsRegular) (x : ZFSet.{u}) :
    x ∈ hKappa κ ↔ ZFSet.card (transitiveClosure x) < κ := by
  sorry

/-- Halbeisen 21.S.h_kappa_basic (the book's gloss that `H_κ` contains all sets hereditarily of
cardinality below `κ`). For an infinite regular cardinal `κ`, every set whose transitive closure has
cardinality below `κ` lies in `H_κ`. new. -/
theorem hKappa_contains_of_card_transitiveClosure_lt (κ : Cardinal.{u}) (hκ : κ.IsRegular) (x : ZFSet.{u})
    (hx : ZFSet.card (transitiveClosure x) < κ) : x ∈ hKappa κ := by
  sorry

/-- Halbeisen 21.S.h_kappa_basic (the instance `H_ω`). The sets in `H_ω` are exactly the hereditarily
finite sets. The cardinal `ω` is regular, so no hypothesis is needed. new. -/
theorem mem_hKappa_aleph0_iff_isHereditarilyFinite (x : ZFSet.{u}) :
    x ∈ hKappa Cardinal.aleph0.{u} ↔ IsHereditarilyFinite x := by
  sorry

/-- Halbeisen 21.S.h_kappa_basic (the instance `H_ω₁`). The sets in `H_{ω₁}` are exactly the hereditarily
countable sets. The cardinal `ω₁` is regular, so no hypothesis is needed. new. -/
theorem mem_hKappa_aleph_one_iff_isHereditarilyCountable (x : ZFSet.{u}) :
    x ∈ hKappa (Cardinal.aleph 1) ↔ IsHereditarilyCountable x := by
  sorry

end Halbeisen
