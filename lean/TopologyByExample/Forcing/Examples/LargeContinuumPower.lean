/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals
import TopologyByExample.Crosswalk.AssertDecl

/-!
# CH with a large power set of the continuum

The same countably closed forcing extension witnesses both CH and
the lower bound ℵ_ω ≤ 2^𝔠. We combine their faithful sentences using
this common model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

/-- A countable transitive model satisfies the joint sentence for CH
and a power set of the continuum of size at least ℵ_ω. -/
def chAndLargeContinuumPowerConsistentWithZFC :
    ConsistentWithZFC ((𝔠 : Cardinal.{0}) = Cardinal.aleph 1 ∧
      Cardinal.aleph.{0} ω ≤ 2 ^ (𝔠 : Cardinal.{0})) :=
  chIndependentOfZFC.toConsistentWithZFC.and
    powerContinuumGeAlephOmegaIndependentOfZFC.toConsistentWithZFC (by
      obtain ⟨M, hCH, _, hPower, _⟩ := exists_ctm_model5a_ch_large_power.{0}
      exact ⟨M, (satisfies_chSentence_iff (M := M.carrier)).mpr hCH,
        (satisfies_powerContinuumGeAlephOmegaSentence_iff (M := M.carrier)).mpr hPower⟩)

assert_standard_axioms chAndLargeContinuumPowerConsistentWithZFC

end TopologyByExample.Forcing
