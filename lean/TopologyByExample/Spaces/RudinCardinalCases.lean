/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinCardinality

/-!
# Explicit cardinal comparison hypotheses for Rudin's space

The two profile comparisons are equivalent to the corresponding inequalities
for `ℵ_ω`. These are propositions used as hypotheses, not additional axioms
of the formal library. Their relative consistency is recorded in the content
references. The first comparison implies the second.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open scoped Cardinal Ordinal

namespace TopologyByExample

/-- A lower bound by the continuum also gives a lower bound by its power set. -/
theorem alephOmega_le_power_continuum_of_le_continuum
    (h : Cardinal.aleph.{0} ω ≤ Cardinal.continuum) :
    Cardinal.aleph.{0} ω ≤ 2 ^ Cardinal.continuum :=
  h.trans (Cardinal.cantor _).le

namespace RudinDowker

/-- Under the large-continuum comparison Rudin's space has cardinality continuum. -/
theorem cardinalityContinuum_of_alephOmega_le
    (h : Cardinal.aleph.{0} ω ≤ Cardinal.continuum) : Cardinal.mk Space = Cardinal.continuum :=
  cardinal_eq_continuum_iff.2 h

/-- Failure of that comparison rules out cardinality continuum. -/
theorem not_cardinalityContinuum_of_not_alephOmega_le
    (h : ¬Cardinal.aleph.{0} ω ≤ Cardinal.continuum) : ¬Cardinal.mk Space = Cardinal.continuum :=
  fun he ↦ h (cardinal_eq_continuum_iff.1 he)

/-- The power-set comparison supplies the corresponding upper bound. -/
theorem cardinalityAtMostPowerContinuum_of_alephOmega_le
    (h : Cardinal.aleph.{0} ω ≤ 2 ^ Cardinal.continuum) :
    Cardinal.mk Space ≤ 2 ^ Cardinal.continuum :=
  cardinal_le_two_power_continuum_iff.2 h

/-- Failure of the power-set comparison rules out that upper bound. -/
theorem not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le
    (h : ¬Cardinal.aleph.{0} ω ≤ 2 ^ Cardinal.continuum) :
    ¬Cardinal.mk Space ≤ 2 ^ Cardinal.continuum :=
  fun he ↦ h (cardinal_le_two_power_continuum_iff.1 he)

end RudinDowker
end TopologyByExample
