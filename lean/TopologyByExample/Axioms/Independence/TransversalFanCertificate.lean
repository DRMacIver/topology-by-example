/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.OCA

/-!
# A common model of MA at ℵ₁ and continuum ℵ₂

The two first-order sentences hold together in Model 8. We use
that model without additional hypotheses about colourings.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

open Cardinal SetTheory

/-- Martin's axiom at ℵ₁ and a continuum of size ℵ₂ hold in a common model. -/
def maOneContinuumTwoConsistentWithZFC :
    ConsistentWithZFC (MartinsAxiomKappa (aleph 1) ∧ continuum.{0} = aleph 2) := by
  refine martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC.and
    continuumEqAleph2IndependentOfZFC.toConsistentWithZFC ?_
  obtain ⟨M, _, hma, hc, _⟩ := exists_ctm_model8_oca_aleph1_ma_aleph1.{0}
  exact ⟨M, satisfies_martinAxiomAleph1Sentence_iff.mpr hma,
    satisfies_continuumEqAleph2Sentence_iff.mpr hc⟩

end TopologyByExample.Forcing
