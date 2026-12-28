/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.CountableModel
public import TopologyByExample.Forcing.Constructible.DiamondStat.Condensation
public import TopologyByExample.Forcing.Constructible.DiamondStat.Sentence

/-!
# `♢` for stationary systems in `L`

Fleissner's version of `♢` for stationary systems holds in every transitive model of the axiom of
constructibility, and there is a countable transitive model of it.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- **Diamond for stationary systems holds in `L`**: every transitive model `M` of `ZFC + V = L`
satisfies `DiamondStatIn M`. -/
theorem diamondStatIn_of_satisfies_axL (hAx : Satisfies M axL.{u}) : DiamondStatIn M := by
  have hProp : SatisfiesAxLProp M :=
    (satisfies_axL_iff TransitiveModel.trans (TransitiveModel.empty_mem M)).mp hAx
  intro κ hκM hReg
  exact diamondStatInAt_of_satisfies_axL hProp hκM hReg

/-- The closed first-order sentence `diamondStatSentence` holds in every transitive model of
`ZFC + V = L`. -/
theorem satisfies_diamondStatSentence_of_satisfies_axL (hAx : Satisfies M axL.{u}) :
    Satisfies M diamondStatSentence.{u} :=
  satisfies_diamondStatSentence_iff.mpr (diamondStatIn_of_satisfies_axL hAx)

/-- There exists a countable
transitive model `M` of `ZFC + V = L` satisfying both `DiamondStatIn M.carrier` and
`Satisfies M.carrier diamondStatSentence`. -/
theorem exists_ctm_diamondStat :
    ∃ M : CTM.{u}, Satisfies M.carrier axL.{u} ∧
      DiamondStatIn M.carrier ∧ Satisfies M.carrier diamondStatSentence.{u} := by
  obtain ⟨M, hAx⟩ := exists_ctm_axL.{u}
  exact ⟨M, hAx, diamondStatIn_of_satisfies_axL hAx,
    satisfies_diamondStatSentence_of_satisfies_axL hAx⟩

end TopologyByExample.Forcing
