/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.QagtPartQ1

/-!
# Cardinal hypotheses in implications and conjunctions

Failure of CH precludes GCH by evaluation at the first infinite cardinal.
This verifies implications with these hypotheses and refutes conjunctions requiring them.
The case of continuum ℵ₂ as a premise uses CH instead.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FailureOfContinuumPremises

open CardinalInvariantsAndPartitions EncyclopediaAndHandbook Opit1SetTheoretic
open Opit2Ch01To17 Opit2Ch57To70 PearlTopologyProceedings1 QagtPartQ1

/-- TBE-OP-2102 has false first premise under CH. -/
theorem maximalClass (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    SoukupConstantOmegaHeightOmegaTwoMaximalClass := by
  intro he
  have hlt : (ℵ₁ : Cardinal.{0}) < aleph 2 := aleph_lt_aleph.mpr (by norm_num)
  exact (hlt.ne (h.symm.trans he)).elim

variable (h : (𝔠 : Cardinal.{0}) ≠ ℵ₁)

include h

private theorem noGCH : ¬ EncyclopediaAndHandbook.GCH := by
  intro hg
  apply h
  rw [← two_power_aleph0, hg ℵ₀ le_rfl, succ_aleph0]

/-- TBE-OP-0522 has false GCH premise. -/
theorem bagaria : BagariaLcsSpaceWidthAlephOneHeightOmegaTwoGch :=
  fun hg => (noGCH h hg).elim

/-- TBE-OP-0762 has false CH premise. -/
theorem remote : PearlNewClassicDowChCccWeightLtAlephOmegaRemote :=
  fun hc => (h hc).elim

/-- TBE-OP-1013 has false CH premise. -/
theorem locallyCompact : PearlC35ChImpliesLocallyCompactCcHsNoncompact :=
  fun hc => (h hc).elim

/-- TBE-OP-1285 requires GCH at the zeroth aleph. -/
theorem lindelof : ¬ TallGchLindelofPSpaceAlephTwoHasLindelofAlephOne := by
  intro hp
  apply h
  simpa only [aleph_zero, two_power_aleph0, zero_add] using hp.1 0

/-- TBE-OP-1679 has false GCH premise. -/
theorem regular : SoukupGchImpliesAllRegularCardinalSeqEqualDClass :=
  fun hg => (noGCH h hg).elim

/-- TBE-OP-1753 has false CH premise. -/
theorem spectrum : ScheepersChOmegaOmegaSpectrumReals :=
  fun hc => (h hc).elim

/-- TBE-OP-2100 has false GCH premise. -/
theorem kurepa : KurepaHypothesisAtAlephOmega :=
  fun hg => (noGCH h hg).elim

/-- TBE-OP-2103 requires GCH. -/
theorem sequences : ¬ SoukupRegularCardinalAllSeqEqualDClassUnderGch :=
  fun hp => noGCH h hp.1

/-- TBE-OP-2117 requires GCH. -/
theorem moore : ¬ TallGchNormalMooreParaLindelof :=
  fun hp => noGCH h hp.1

/-- TBE-OP-2946 has false GCH premise. -/
theorem omitting : CompactT2OmittingAlephTwoUnderGch :=
  fun hg => (noGCH h hg).elim

/-- TBE-OP-2970 has false CH premise. -/
theorem normal : WatsonChNormalNonCwhCharAlephTwo :=
  fun hc => (h hc).elim

/-- TBE-OP-3405 has false CH premise. -/
theorem collectionwise : ChSmallCharAlephOneCwnImpliesCwn :=
  fun hc => (h hc).elim

/-- TBE-OP-3667 has false GCH premise. -/
theorem scattered : LcsSpaceConstantAlephOneSequenceAllLtOmegaThreeUnderGch :=
  fun hg => (noGCH h hg).elim

/-- TBE-OP-3669 has false GCH premise. -/
theorem aronszajn : GchImpliesTwoNonClubIsomorphicSigmaClosedAlephTwoAronszajn :=
  fun hg => (noGCH h hg).elim

/-- TBE-OP-3671 has false CH premise. -/
theorem pSpace : ChNormalNonCwhPSpaceCharAlephTwo :=
  fun hc => (h hc).elim

/-- TBE-OP-4059 has false GCH premise. -/
theorem closedSubset : CompactT2ClosedSubsetEveryUncountableCofCardUnderGch :=
  fun hg => (noGCH h hg).elim

/-- TBE-OP-4078 has false CH premise. -/
theorem weak : WatsonChNormalFcWeaklyAlephTwoCwh :=
  fun hc => (h hc).elim

/-- TBE-OP-4810 requires GCH. -/
theorem precaliber : ¬ TallPrecaliberAlephOneImpliesAlephOmegaPlusOneUnderGch :=
  fun hp => noGCH h hp.1

/-- TBE-OP-11265 has false CH premise. -/
theorem families : WatsonChLargeSmallFamiliesOmegaOneNonemptySmall :=
  fun hc => (h hc).elim

/-- TBE-OP-11268 requires CH. -/
theorem dichotomy : ¬ CompactT2WeightAlephOneDichotomyWithChAndLargePowerAlephOne :=
  fun hp => h hp.1

end TopologyByExample.OpenProblems.Resolved.FailureOfContinuumPremises
