/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanSyntax
public import TopologyByExample.OpenProblems.Resolved.FanFaithful
public import TopologyByExample.Axioms.Independence.PFA
public import TopologyByExample.OpenProblems.FrontierMined.Admissions

/-!
# Small tightness of the countable power of the cofinite fan

Relative to a supercompact cardinal it is consistent that the countable power of the real cofinite
fan has tightness below the continuum. In the extension of a model with a supercompact cardinal
`κ` by `2 ^ κ` Cohen reals, separation of systems of points by sets with finite sections reflects
to subsystems of size at most `κ`, and this principle bounds the tightness by `κ`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.FanReflection

open Forcing

/-- Reflection of separation is consistent relative to a supercompact cardinal. -/
@[expose] noncomputable def separationReflectsConsistent :
    ConsistentRelativeToSupercompact SeparationReflects where
  sentence := exists_sentence.choose
  isSentence := exists_sentence.choose_spec.1
  faithful := (exists_sentence.choose_spec.2 Set.univ).trans faithful
  model M _ h := by
    obtain ⟨N, hN⟩ := exists_model M h
    exact ⟨N, (exists_sentence.choose_spec.2 N.carrier).mpr hN⟩

/-- If separation reflects, the countable power of the real cofinite fan has tightness below the
continuum. -/
theorem op11194_of_separationReflects (h : SeparationReflects) :
    FrontierMined.SmallCofiniteFanPowerTightness :=
  tightness_lt_of_reflects h

end TopologyByExample.OpenProblems.Resolved.FanReflection
