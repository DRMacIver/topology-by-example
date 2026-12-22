/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.DiamondStat
public import TopologyByExample.Cardinals.GchBaseConsistency

/-!
# Joint consistency of diamond for stationary systems with GCH

Fleissner's diamond for stationary systems (`DiamondForStationarySystems`) and the Generalized
Continuum Hypothesis (`TopologyByExample.Cardinals.GCH`) both hold in the constructible model
(Model 1, `L`): `exists_ctm_diamondStat` supplies a countable transitive model of `V = L` in which
`diamondStatSentence` holds, and `gchIn_of_satisfies_axL` gives GCH there.

* `diamondStatGchConsistentWithZFC :
    ConsistentWithZFC (DiamondForStationarySystems ∧ Cardinals.GCH.{0})`.
* `gchIndependentOfZFC` combines the constructible model with a model where even CH fails.

The bundle certifies that a closed first-order sentence of set theory, which in the ambient
universe says exactly the stated Lean proposition, holds in a countable transitive model of ZFC.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
Codex (OpenAI's AI model) added the independence argument under the same direction.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

open OrdinalCombinatorics

/-- **Model 1 (`L`)**: `DiamondForStationarySystems` and `GCH` hold together. -/
def diamondStatGchConsistentWithZFC :
    ConsistentWithZFC (DiamondForStationarySystems ∧ Cardinals.GCH.{0}) :=
  diamondForStationarySystemsIndependentOfZFC.toConsistentWithZFC.and
    Cardinals.gchConsistentWithZFC
    (by
      obtain ⟨M, hAx, _, hDSSat⟩ := exists_ctm_diamondStat.{0}
      exact ⟨M, hDSSat, satisfies_gchSentence_iff.mpr (gchIn_of_satisfies_axL hAx)⟩)

/-- GCH holds in the constructible model. Its instance at ℵ₀ already fails in
the Cohen model. -/
def gchIndependentOfZFC : IndependentOfZFC Cardinals.GCH.{0} where
  sentence := gchSentence
  isSentence := isSentence_gchSentence
  faithful := Cardinals.satisfies_gchSentence_univ_iff
  model := Cardinals.gchConsistentWithZFC.model
  model_not := by
    obtain ⟨M, h⟩ := exists_ctm_not_CH.{0}
    exact ⟨M, fun hs ↦ h (gchIn_implies_chIn (satisfies_gchSentence_iff.mp hs))⟩

end TopologyByExample.Forcing
