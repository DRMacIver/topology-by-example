/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.star_leq_basic: basic facts about the cardinal relations `≤` and `≤*`

The item records three elementary facts about the cardinal relations: the ordering `≤` of cardinals is reflexive,
it is transitive, and a cardinal inequality `𝔪 ≤ 𝔫` implies `𝔪 ≤* 𝔫`. Each fact becomes one theorem below. The
relation `≤` is Mathlib's order on `Cardinal.{u}`, and `≤*` is the glossary notion `CardStarLE` (Chapter 5). The
inclusion of `≤` in `≤*` is the glossary bridge `cardStarLE_of_le`, which states it for every cardinal inequality;
the theorem below restates it as the item's claim.

The statements are universe-polymorphic, since they concern arbitrary cardinals. No degenerate-case hypothesis is
needed, and no hypothesis is added. The item's remarks that `≤*` is not in general antisymmetric and that the
converse of the inclusion fails in ZF are not stated here, since the item does not claim them.

Nothing from the item is deferred. Reflexivity and transitivity are Mathlib's order facts for cardinals, and the
inclusion is the glossary bridge, so each proof is a single term.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.S.star_leq_basic. The cardinal relation `≤` is reflexive. -/
theorem cardinal_le_refl (m : Cardinal.{u}) : m ≤ m :=
  le_rfl

/-- Halbeisen 5.S.star_leq_basic. The cardinal relation `≤` is transitive. -/
theorem cardinal_le_trans {m n k : Cardinal.{u}} (h₁ : m ≤ n) (h₂ : n ≤ k) : m ≤ k :=
  le_trans h₁ h₂

/-- Halbeisen 5.S.star_leq_basic. If `𝔪 ≤ 𝔫` for cardinals `𝔪` and `𝔫`, then `𝔪 ≤* 𝔫`. -/
theorem cardStarLE_of_cardinal_le {m n : Cardinal.{u}} (h : m ≤ n) : CardStarLE m n :=
  cardStarLE_of_le h

end Halbeisen
