/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.LaverPrinciplesSentence
public import TopologyByExample.Forcing.LaverHitting.Model

/-!
# Independence of the joint Laver principles

The two hypotheses of Dow's amalgamation theorem hold together after
iterating Laver forcing over a model of CH. CH itself refutes the second.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

open Alpha

/-- The Laver principles hold in the iterated Laver extension and fail in L. -/
def laverPrinciplesIndependentOfZFC : IndependentOfZFC LaverPrinciples where
  sentence := laverPrinciplesSentence
  isSentence := isSentence_laverPrinciplesSentence
  faithful := laverPrinciplesSentence_univ_iff
  model := by
    obtain ⟨N, hN⟩ := exists_ctm_laverPrinciples.{0}
    exact ⟨N, (laverPrinciplesSentence_iff N.carrier).mpr hN⟩
  model_not := by
    obtain ⟨N, hCH⟩ := exists_ctm_ch_constructible.{0}
    exact ⟨N, fun h ↦ ((laverPrinciplesSentence_iff N.carrier).mp h).2
      (chIn_implies_boundingNumberEqAleph1In hCH)⟩

end TopologyByExample.Forcing
