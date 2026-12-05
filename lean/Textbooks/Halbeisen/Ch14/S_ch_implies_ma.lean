/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.S.ch_implies_ma: the continuum hypothesis implies Martin's Axiom

The item makes two remarks. Under the continuum hypothesis, a cardinal κ is below 𝔠 exactly when κ is at most
ω. Consequently, by the case κ = ω of MA(κ) (Proposition 14.0, which the glossary proves as `maκ_aleph0`), the
continuum hypothesis yields Martin's Axiom. The two remarks are stated as separate theorems: the cardinal
comparison takes the glossary predicate `CH` as an explicit hypothesis, and the implication is the statement
`CH → MA` with the glossary predicates `MA` and `CH`.

The reduction of MA to MA(κ) for κ below 𝔠 is the glossary equivalence `ma_iff_forall_maKappa`; the proof of
the implication is not given here. Nothing in the item is deferred, and no hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 14.S.ch_implies_ma. Under the continuum hypothesis, a cardinal κ is strictly below 𝔠 exactly
when it is at most ω. -/
theorem lt_continuum_iff_le_aleph0_of_ch (hCH : CH) (κ : Cardinal.{0}) :
    κ < Cardinal.continuum.{0} ↔ κ ≤ Cardinal.aleph0.{0} := by
  sorry

/-- Halbeisen 14.S.ch_implies_ma. The continuum hypothesis implies Martin's Axiom. -/
theorem ch_implies_ma : CH → MA := by
  sorry

end Halbeisen
