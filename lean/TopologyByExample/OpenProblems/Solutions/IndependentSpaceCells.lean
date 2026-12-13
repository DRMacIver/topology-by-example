/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.Spaces.FranklinRajagopalanPower

/-!
# Independence of seven named-space questions

For each question, the two conditional space theorems identify the answer with a statement
of cardinal arithmetic or its negation. The forcing bridge transports an existing independence
certificate across that equivalence. Its first-order sentence expresses the cardinal statement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells

open FrontierMined Forcing

/-- The cardinal criterion for TBE-OP-5549. -/
theorem iff5549 : PartialMatchCantorCubeOmegaOneHasContainsBetaNat ↔
    (Cardinal.continuum.{0} = Cardinal.aleph 1) := by
  classical
  exact ⟨fun h ↦ by_contra fun hn ↦
        CantorCubeOmegaOne.not_containsBetaNat_of_ne_ch hn h,
    CantorCubeOmegaOne.containsBetaNat_of_ch⟩

/-- The forcing certificate for TBE-OP-5549. -/
def op5549 : IndependentOfZFC PartialMatchCantorCubeOmegaOneHasContainsBetaNat :=
  chIndependentOfZFC.congr iff5549.symm

/-- The cardinal criterion for TBE-OP-5550. -/
theorem iff5550 : PartialMatchCantorCubeOmegaOneHasSequentiallyCompact ↔
    ¬ (CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) := by
  classical
  exact ⟨fun h ↦ by_contra fun hn ↦
        CantorCubeOmegaOne.not_seqCompactSpace_of_splittingNumber_eq_aleph_one (not_not.mp hn) h,
    CantorCubeOmegaOne.seqCompactSpace_of_splittingNumber_ne_aleph_one⟩

/-- The forcing certificate for TBE-OP-5550. -/
def op5550 : IndependentOfZFC PartialMatchCantorCubeOmegaOneHasSequentiallyCompact :=
  splittingNumberEqAleph1IndependentOfZFC.neg.congr iff5550.symm

/-- The cardinal criterion for TBE-OP-5612. -/
theorem iff5612 : PartialMatchFranklinRajagopalanPowerHasFirstCountable ↔
    (towerNumber = Cardinal.aleph 1) := by
  classical
  exact ⟨fun h ↦ by_contra fun hn ↦
        FranklinRajagopalanPower.not_firstCountableTopology_of_towerNumber_ne hn h,
    FranklinRajagopalanPower.firstCountableTopology_of_towerNumber_eq⟩

/-- The forcing certificate for TBE-OP-5612. -/
def op5612 : IndependentOfZFC PartialMatchFranklinRajagopalanPowerHasFirstCountable :=
  towerNumberEqAleph1IndependentOfZFC.congr iff5612.symm

/-- The cardinal criterion for TBE-OP-5613. -/
theorem iff5613 : PartialMatchFranklinRajagopalanSpaceHasFirstCountable ↔
    (towerNumber = Cardinal.aleph 1) := by
  classical
  exact ⟨fun h ↦ by_contra fun hn ↦
        FranklinRajagopalan.not_firstCountableTopology_of_towerNumber_ne hn h,
    FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq⟩

/-- The forcing certificate for TBE-OP-5613. -/
def op5613 : IndependentOfZFC PartialMatchFranklinRajagopalanSpaceHasFirstCountable :=
  towerNumberEqAleph1IndependentOfZFC.congr iff5613.symm

/-- The cardinal criterion for TBE-OP-5761. -/
theorem iff5761 : PartialMatchStoneCechOmegaOneHasWeightAtMostC ↔
    (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) := by
  classical
  exact ⟨fun h ↦ by_contra fun hn ↦
        StoneCechOmegaOne.not_weightAtMostContinuum_of_two_pow_aleph_one_ne hn h,
    StoneCechOmegaOne.weightAtMostContinuum_of_two_pow_aleph_one⟩

/-- The forcing certificate for TBE-OP-5761. -/
def op5761 : IndependentOfZFC PartialMatchStoneCechOmegaOneHasWeightAtMostC :=
  powerAleph1EqContinuumIndependentOfZFC.congr iff5761.symm

/-- The cardinal criterion for TBE-OP-5784. -/
theorem iff5784 : PartialMatchTychonoffCubeOmegaOneHasContainsBetaNat ↔
    (Cardinal.continuum.{0} = Cardinal.aleph 1) := by
  classical
  exact ⟨fun h ↦ by_contra fun hn ↦
        TychonoffCubeOmegaOne.not_containsBetaNat_of_ne_ch hn h,
    TychonoffCubeOmegaOne.containsBetaNat_of_ch⟩

/-- The forcing certificate for TBE-OP-5784. -/
def op5784 : IndependentOfZFC PartialMatchTychonoffCubeOmegaOneHasContainsBetaNat :=
  chIndependentOfZFC.congr iff5784.symm

/-- The cardinal criterion for TBE-OP-5785. -/
theorem iff5785 : PartialMatchTychonoffCubeOmegaOneHasSequentiallyCompact ↔
    ¬ (CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) := by
  classical
  exact ⟨fun h ↦ by_contra fun hn ↦
        TychonoffCubeOmegaOne.not_seqCompactSpace_of_splittingNumber_eq_aleph_one (not_not.mp hn) h,
    TychonoffCubeOmegaOne.seqCompactSpace_of_splittingNumber_ne_aleph_one⟩

/-- The forcing certificate for TBE-OP-5785. -/
def op5785 : IndependentOfZFC PartialMatchTychonoffCubeOmegaOneHasSequentiallyCompact :=
  splittingNumberEqAleph1IndependentOfZFC.neg.congr iff5785.symm

end TopologyByExample.OpenProblems.Solutions.IndependentSpaceCells
