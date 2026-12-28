/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.CountablyClosed.LargePower
import TopologyByExample.Forcing.MartinAxiom.Formulas
import TopologyByExample.Forcing.MartinAxiom.Models
import TopologyByExample.Forcing.MartinAxiom.Sentences

/-!
# The continuum hypothesis with a large power of the continuum

The continuum hypothesis is consistent with `ℵ_ω ≤ 2^𝔠`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

open scoped Cardinal Ordinal

/-- A countable transitive model satisfies the joint sentence for CH
and a power set of the continuum of size at least ℵ_ω. -/
def chAndLargeContinuumPowerConsistentWithZFC :
    ConsistentWithZFC ((𝔠 : Cardinal.{0}) = Cardinal.aleph 1 ∧
      Cardinal.aleph.{0} ω ≤ 2 ^ (𝔠 : Cardinal.{0})) :=
  chIndependentOfZFC.toConsistentWithZFC.and
    powerContinuumGeAlephOmegaIndependentOfZFC.toConsistentWithZFC (by
      obtain ⟨M, hCH, _, hPower, _⟩ := exists_ctm_ch_large_powerContinuum.{0}
      exact ⟨M, (satisfies_chSentence_iff (M := M.carrier)).mpr hCH,
        (satisfies_powerContinuumGeAlephOmegaSentence_iff (M := M.carrier)).mpr hPower⟩)

assert_standard_axioms chAndLargeContinuumPowerConsistentWithZFC

end TopologyByExample.Forcing
