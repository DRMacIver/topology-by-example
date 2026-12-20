/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.Opit1SetTheoretic

/-!
# Continuum restrictions in ultrafilter questions

The cardinal requirement alone rules out three conjunctions under CH. Two implications
hold when their hypotheses on the continuum fail. These observations leave the requested
ultrafilter constructions open.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.UltrafilterContinuumSides

open PorterWoodsMonkSetTheory Opit1SetTheoretic

private theorem small (h : CHProp) : ¬ aleph 3 ≤ (𝔠 : Cardinal.{0}) := by
  rw [h]
  exact (aleph_lt_aleph.mpr (by norm_num)).not_ge

/-- The large continuum required by TBE-OP-1398 fails under CH. -/
theorem no_unique (h : CHProp) : ¬ UniquePPointConsistentWithContinuumAtLeastAlephThree :=
  fun hx => small h hx.1

/-- The large continuum required by TBE-OP-1665 fails under CH. -/
theorem no_dichotomy (h : CHProp) :
    ¬ FilterDichotomyConsistentWithContinuumAtLeastAlephThree :=
  fun hx => small h hx.1

/-- The large continuum required by TBE-OP-2692 fails under CH. -/
theorem no_ramsey (h : CHProp) :
    ¬ CountablyManyNonIsoRamseyUltrafiltersWithContinuumAtLeastAlephThree :=
  fun hx => small h hx.1

/-- The premise of TBE-OP-1320 fails under the negation of CH. -/
theorem preservation (h : ¬ CHProp) : CHDefinableProperIdealPreservesRamseyNotAllPPoints :=
  fun hc => (h hc).elim

/-- The premise of TBE-OP-4252 fails under CH. -/
theorem gap (h : CHProp) : HartVanMillMaNotChGapSelectiveUltrafilter :=
  fun hm => (hm.2 h).elim

end TopologyByExample.OpenProblems.Resolved.UltrafilterContinuumSides
