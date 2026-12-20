/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# Conjunctions incompatible with CH

The cardinal requirements alone imply that the continuum is larger than ℵ₁.
This gives the negative consistency direction and leaves joint consistency open.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ContinuumConjunctions

open BetaNatAndUltrafilters CompactaAndHomogeneity EncyclopediaAndHandbook Opit1SetTheoretic
open Opit2Ch01To17 Opit2Ch38To55 PorterWoodsMonkSetTheory QagtPartQ2 RecentProgress3Part2
open SelectionAndReals SpmAndArxivSurveys

variable (h : CHProp)

include h

private theorem small : (𝔠 : Cardinal.{0}) < aleph 2 := by
  rw [h]
  exact aleph_lt_aleph.mpr (by norm_num)

private theorem small' : (𝔠 : Cardinal.{0}) < aleph 3 := by
  rw [h]
  exact aleph_lt_aleph.mpr (by norm_num)

/-- TBE-OP-0257 requires continuum greater than ℵ₂. -/
theorem noSSpaces : ¬ NoSSpacesConsistentWithContinuumGtAlephTwo :=
  fun hp => (small h).not_ge hp.1.le

/-- TBE-OP-0523 requires continuum at least ℵ₃. -/
theorem baumgartner : ¬ BaumgartnerAxiomConsistentWithContinuumAtLeastAlephThree :=
  fun hp => (small' h).not_ge hp.1

/-- TBE-OP-0558 requires continuum greater than ℵ₂. -/
theorem oga : ¬ OngayValverdeConsistencyOgaWithLargeContinuum :=
  fun hp => (small h).not_ge hp.2.le

/-- TBE-OP-0784 requires continuum at least ℵ₂. -/
theorem koszmider : ¬ KoszmiderBetaNatRemainderOmitsOmegaTwo :=
  fun hp => (small h).not_ge hp.1

/-- TBE-OP-1010 requires continuum greater than ℵ₁. -/
theorem splitting : ¬ DowCompactSequentialInfiniteOrderSEqC :=
  fun hp => hp.2.1.ne h.symm

/-- TBE-OP-1160 requires continuum at least ℵ₃. -/
theorem lifting : ¬ BorelLiftingUnitIntervalWithContinuumAtLeastAlephThree :=
  fun hp => (small' h).not_ge hp.1

/-- TBE-OP-1693 requires the failure of CH. -/
theorem totallyNontrivial : ¬ HartVanMillMaNotChTotallyNontrivialAutohomeo :=
  fun hp => hp.2.1 h

/-- TBE-OP-1729 requires continuum at least ℵ₂. -/
theorem soca : ¬ OngayValverdeConsistencySocaAleph2 :=
  fun hp => (small h).not_ge hp.1

/-- TBE-OP-1733 requires the failure of CH. -/
theorem universalCompact : ¬ ExistsUniversalCompactWeightAleph1UnderNotCh :=
  fun hp => hp.1 h

/-- TBE-OP-2142 requires the failure of CH. -/
theorem universalMap : ¬ ExistsUniversalAutohomeoBetaNatRemainder :=
  fun hp => hp.1 h

/-- TBE-OP-2166 requires continuum greater than ℵ₁. -/
theorem borelOrder : ¬ RandomModelHasSeparableMetricOfBorelOrderThree :=
  fun hp => hp.2.2.2.1.ne h.symm

/-- TBE-OP-2173 requires cov(meagre) to be both ℵ₁ and smaller than the continuum. -/
theorem luzin : ¬ CovMeagreAlephOneWithCLuzinSet :=
  fun hp => hp.2.1.ne (hp.1.trans h.symm)

/-- TBE-OP-2183 requires the failure of CH. -/
theorem sequentialOrder : ¬ DowCompactSequentialOrderOmega1NotCh :=
  fun hp => hp.1 h

/-- TBE-OP-2549 requires continuum greater than ℵ₁. -/
theorem manifold : ¬ ConsistentNotChManifoldWeightLtCMetrizableOrOmegaOne :=
  fun hp => hp.1.ne h.symm

/-- TBE-OP-2989 requires continuum greater than ℵ₁. -/
theorem almostDisjoint : ¬ FuchinoGeschkeSoukupAPlusAlephOneEqualsAlephOneLtContinuum :=
  fun hp => hp.1.ne h.symm

/-- TBE-OP-3578 requires continuum greater than ℵ₁. -/
theorem random : ¬ RandomModelInvariantsImplyUnitIntervalBorelLifting :=
  fun hp => hp.2.2.1.ne h.symm

/-- TBE-OP-3675 requires tower number ℵ₂, bounded above by the continuum. -/
theorem tower : ¬ NyikosTowerAlephTwoAscendingOmegaOneTightGap :=
  fun hp => (small h).not_ge (hp.1.ge.trans TopologyByExample.towerNumber_le_continuum)

/-- TBE-OP-3726 requires continuum greater than ℵ₁. -/
theorem lindelof : ¬ MartinezNotChOmegaOneLindelofPSpaceSizeAlephTwoIsD :=
  fun hp => hp.1.ne h.symm

/-- TBE-OP-4292 requires continuum greater than ℵ₁. -/
theorem bounding : ¬ DowCompactSequentialInfiniteOrderBEqC :=
  fun hp => hp.1.2.ne h.symm

/-- TBE-OP-4620 requires continuum equal to ℵ₃. -/
theorem generator : ¬ WatsonPowerSetOmegaOneGenSizeAlephTwo :=
  fun hp => (small' h).ne (two_power_aleph0.symm.trans hp.1)

end TopologyByExample.OpenProblems.Resolved.ContinuumConjunctions
