/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen, Related Result 87: rapid filters

This file records the two claims of the Related Result about rapid filters that are not remarks on
consistency or independence. The first says that the increasing enumerations of the members of a rapid
filter form a dominating family. The second says that every Q-point is rapid. Rapidity is the glossary
notion `IsRapidFilter`, which requires a free filter and reads `f(n)` as the set of numbers below `f n`.
The membership of the book's filter in `[ω]^ω` is supplied by `IsFreeFilter`, so the increasing
enumerations are defined on every member, and no hypothesis is added. The remarks on consistency
(rapid filters that fail to be Q-points) and on independence (whether rapid filters exist) concern models
of set theory and are not stated here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 87 (the dominating family of enumerations). For every rapid filter `F` on `ℕ`,
the family of increasing enumerations `incEnum x` of its members is dominating: every function `f : ℕ → ℕ`
is eventually strictly below some member of the family. The book states this as a consequence of the
definition. -/
def RelatedResult.rapid_enumerations_dominating : Prop :=
  ∀ F : Filter ℕ, IsRapidFilter F → IsDominatingFamily (incEnum '' F.sets)

/-- Halbeisen, Related Result 87 (Q-points are rapid). Every Q-point, that is every free ultrafilter `U` on `ℕ`
with the Q-point property, is a rapid filter. -/
def RelatedResult.qPoint_isRapid : Prop :=
  ∀ U : Ultrafilter ℕ, IsQPointUltrafilter U → IsRapidFilter (U : Filter ℕ)

end Halbeisen
