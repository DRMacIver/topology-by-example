/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.Model
public import TopologyByExample.Forcing.Certificates.Sentence
import TopologyByExample.Forcing.Laver.Splitting
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The continuum and the splitting family in the Laver model

Keep the continuum bound with the hitting principle so that the
result can be compared directly with the other two models.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration CTM.Witnesses CardinalCharacteristics
open scoped Cardinal

/-- Small hitting already yields a splitting family of size ℵ₁. -/
theorem splitting_of_small_hitting (h : Alpha.SmallHitting) : splittingNumber = ℵ₁ :=
  splittingNumberEqAleph1In_univ_iff.mp (SmallHittingIn.univ_iff.mpr h).splittingNumberEqAleph1In

/-- The two hypotheses and the value of the continuum hold simultaneously. -/
theorem consistent_laver_continuum : Nonempty (ConsistentWithZFC
    (Alpha.LaverPrinciples ∧ (𝔠 : Cardinal.{0}) = ℵ_ 2)) := by
  obtain ⟨M, hCH⟩ := exists_ctm_ch_constructible.{0}
  obtain ⟨G, hG, -⟩ := exists_generic M (laverIterPoset M) (laverIterPoset M).one_mem_P
  let N := M.extend (laverIterPoset M) hG
  have h₁ : N.Witnesses Alpha.LaverPrinciples := of_sentence
    (R := fun V _ ↦ SmallHittingIn V ∧ ¬BoundingNumberEqAleph1In V)
    ⟨_, isSentence_laverPrinciplesSentence, fun V _ ↦ laverPrinciplesSentence_iff V⟩
    ((laverPrinciplesSentence_iff _).symm.trans laverPrinciplesSentence_univ_iff)
    (laverPrinciplesIn_laver M hCH hG)
  have h₂ : N.Witnesses ((𝔠 : Cardinal.{0}) = ℵ_ 2) :=
    of_sentence (R := fun K _ ↦ ContinuumEqAleph2In K)
      ⟨_, isSentence_continuumEqAleph2Sentence, fun _ _ ↦ satisfies_continuumEqAleph2Sentence_iff⟩
      continuumEqAleph2In_univ_iff (allPic_laver.continuumEqAleph2In hCH hG
        (supplies_laver.mono fun N _ h ↦ h ▸ addsReal_laver N).cofinally)
  exact (h₁.and h₂).consistent

assert_standard_axioms consistent_laver_continuum

end TopologyByExample.Forcing
