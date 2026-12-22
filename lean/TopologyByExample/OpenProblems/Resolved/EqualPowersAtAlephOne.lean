/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-!
# Equal power sets at ℵ₀ and ℵ₁

When the power set of ℵ₁ has size continuum, the strict inequality in the weak
continuum hypothesis fails. Implications with this premise follow, and conjunctions
requiring it are false. The questions under strict inequality remain.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.EqualPowersAtAlephOne

open GeneralAndOrdered Opit1SetTheoretic Opit2Ch01To17 PearlTopologyProceedings2

variable (h : (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠)

include h

private theorem noGap : ¬ (2 : Cardinal.{0}) ^ ℵ₀ < 2 ^ (ℵ₁ : Cardinal.{0}) :=
  (two_power_aleph0.trans h.symm).not_lt

/-- TBE-OP-0565 holds at equal powers. -/
theorem moore : OxfordMoore1WeakChImpliesNontrivialAutohomeoBetaNatRemainder :=
  fun hg => (noGap h hg).elim

/-- TBE-OP-1021 holds at equal powers. -/
theorem compact : ArhangelskiiS16WeakChImpliesNonseparablePerfectlyNormalCompact :=
  fun hg => (noGap h hg).elim

/-- TBE-OP-2561 requires unequal powers. -/
theorem reed : ¬ ReedDeltaSetNotQSetWithCardinalInequality :=
  fun hp => noGap h hp.1

/-- TBE-OP-3065 requires unequal powers. -/
theorem ccc : ¬ GomesDaSilvaFirstCountableCccPropertyAUncountableClosedDiscrete :=
  fun hp => noGap h hp.1

/-- TBE-OP-4258 holds at equal powers. -/
theorem generator : WatsonPowerSetOmegaOneCountableUnionsGen :=
  fun hg => (noGap h hg).elim

/-- TBE-OP-4717 holds at equal powers. -/
theorem normal : TallCardinalInequalityWitnessNormalitySeparated :=
  fun hg => (noGap h hg).elim

/-- TBE-OP-4756 requires unequal powers. -/
theorem separable : ¬ BonanzingaMatveevSeparablePropertyAUncountableClosedDiscrete :=
  fun hp => noGap h hp.1

end TopologyByExample.OpenProblems.Resolved.EqualPowersAtAlephOne
