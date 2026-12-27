/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.Forcing.Principles.Meagre
import TopologyByExample.Forcing.CantorSpace.Luzin
import TopologyByExample.Forcing.CantorSpace.NullCodes
import TopologyByExample.Forcing.CantorSpace.Rothberger
import TopologyByExample.Forcing.CantorSpace.Sierpinski
import TopologyByExample.Forcing.Cohen.Covering
import TopologyByExample.Forcing.Cohen.Luzin
import TopologyByExample.Forcing.Cohen.Reals

/-!
# Independence of the covering number of category being ℵ₁

The internal formulation uses nowhere dense trees in Cantor space. Its
ambient interpretation agrees with the covering number on Baire space.
CH gives the small value and adding ℵ₂ Cohen reals gives a larger value.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

open CardinalCharacteristics

/-- The first-order assertion that at most ℵ₁ nowhere dense trees cover Cantor space. -/
def meagreCoveringEqAleph1Sentence : ZFFormula := exists_meagreCovering_sentence.choose

/-- Interpretation of the tree-cover sentence in a transitive model. -/
theorem meagreCoveringEqAleph1Sentence_iff (M : Set ZFSet.{0}) [TransitiveModel M] :
    Satisfies M meagreCoveringEqAleph1Sentence ↔ MeagreCoveringEqAleph1In M :=
  exists_meagreCovering_sentence.choose_spec.2 M

/-- Every model of CH satisfies the tree-cover sentence. -/
theorem meagreCoveringSentence_of_ch {M : Set ZFSet.{0}} [TransitiveModel M] (h : CHIn M) :
    Satisfies M meagreCoveringEqAleph1Sentence :=
  (meagreCoveringEqAleph1Sentence_iff M).mpr
    (dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In
      (chIn_implies_dominatingNumberEqAleph1In h))

/-- The sentence expressing cov(ℳ) = ℵ₁ is independent of ZFC. -/
def meagreCoveringEqAleph1IndependentOfZFC :
    IndependentOfZFC (meagreCoveringNumber = Cardinal.aleph 1) where
  sentence := meagreCoveringEqAleph1Sentence
  isSentence := exists_meagreCovering_sentence.choose_spec.1
  faithful := (meagreCoveringEqAleph1Sentence_iff Set.univ).trans meagreCoveringEqAleph1In_univ_iff
  model := by
    obtain ⟨M, h⟩ := exists_ctm_ch_constructible.{0}
    exact ⟨M, meagreCoveringSentence_of_ch h⟩
  model_not := by
    obtain ⟨M, _⟩ := exists_ctm_ch_constructible.{0}
    let P := cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem
    obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
    exact ⟨M.extend P hG, fun h ↦ cohenPoset_not_meagreCoveringEqAleph1In M
      aleph2In_mem not_hasInjectionIn_aleph2In_aleph1In hG
      ((meagreCoveringEqAleph1Sentence_iff _).mp h)⟩

end TopologyByExample.Forcing
