/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Forcing.Principles.NullCovering
import TopologyByExample.Forcing.FiniteSupportAlpha.NullCoveringModels
import TopologyByExample.Forcing.RandomExtension.Model

/-!
# A small bounding number and a large null covering number

Over a model of CH add ℵ₂ random reals. This preserves a dominating family of size
ℵ₁ while raising both the continuum and the covering number for null sets to ℵ₂.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.RandomSelection

noncomputable section

open Forcing TransitiveModel

/-- The cardinal values needed for selection from open subsets of function spaces. -/
@[expose] public def RandomBounds : Prop :=
  CardinalCharacteristics.boundingNumber = ℵ₁ ∧
    𝔠 = (ℵ_ 2 : Cardinal.{0}) ∧ CardinalCharacteristics.nullCoveringNumber = 𝔠

private theorem randomModel :
    ∃ N : CTM.{0}, BoundingNumberEqAleph1In N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NullCoveringEqContinuumIn N.carrier := by
  obtain ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{0}
  have hch := gchIn_implies_chIn hGCH
  obtain ⟨G, hG, -⟩ := exists_generic M (randomAleph2 M) (randomAleph2 M).one_mem_P
  let N := M.extend (randomAleph2 M) hG
  have hc : ContinuumEqAleph2In N.carrier :=
    randomAleph2_continuum M hG (hasInjectionIn_trans (powersetIn_mem omega_mem)
      aleph1In_mem aleph2In_mem hch
      (hasInjectionIn_of_subset aleph1In_mem (isOrdinal_aleph2In.isTransitive _
        aleph1In_mem_aleph2In)))
  have hb : BoundingNumberEqAleph1In N.carrier :=
    dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In
      (randomPoset_preserves_dominatingNumberEqAleph1 M _ _ hG
        (chIn_implies_dominatingNumberEqAleph1In hch))
  have hn : NullCoveringEqContinuumIn N.carrier :=
    LastStep.nullCoveringEqContinuumIn_of_random (hG := hG) .refl hc
  exact ⟨N, hb, hc, hn⟩

/-- The three values hold in one random extension. -/
public def randomBoundsConsistent : ConsistentWithZFC RandomBounds := by
  let φ := NullCoveringEqContinuumIn.exists_sentence.choose
  have hφ := NullCoveringEqContinuumIn.exists_sentence.choose_spec.1
  have hsat := NullCoveringEqContinuumIn.exists_sentence.choose_spec.2
  let N := randomModel.choose
  have hb := randomModel.choose_spec.1
  have hc := randomModel.choose_spec.2.1
  have hn := randomModel.choose_spec.2.2
  let C : ConsistentWithZFC (CardinalCharacteristics.nullCoveringNumber = 𝔠) :=
    ⟨φ, hφ, (hsat Set.univ).trans nullCoveringEqContinuumIn_univ_iff, N, (hsat _).mpr hn⟩
  have hbc := satisfies_boundingNumberEqAleph1Sentence_iff.mpr hb
  have hcc := satisfies_continuumEqAleph2Sentence_iff.mpr hc
  exact boundingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC.and
    (continuumEqAleph2IndependentOfZFC.toConsistentWithZFC.and C
      ⟨N, hcc, (hsat _).mpr hn⟩) ⟨N, hbc, hcc, (hsat _).mpr hn⟩

end

end TopologyByExample.OpenProblems.Resolved.RandomSelection
