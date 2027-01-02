/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CohenRowTraces
public import TopologyByExample.Forcing.Principles.Meagre
public import TopologyByExample.Forcing.RowBounds.Principle
import TopologyByExample.Axioms.Independence.CohenRowTraces
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Cohen.Luzin
import TopologyByExample.Forcing.RowBounds.BridgeSentences
import TopologyByExample.Forcing.RowBounds.BridgeUniverse

/-!
# Category in the models for row bounds and Cohen traces

The hypotheses for the two constructions can each be certified together
with non(ℳ) = ℵ₁ and cov(ℳ) > ℵ₁. In the Cohen model the first ℵ₁
generic reals form a Luzin set, giving the uniformity number.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel CardinalCharacteristics CTM.Witnesses
open scoped Cardinal

/-- The same sentence for the uniformity number serves both constructions. -/
private theorem uniformity {K : CTM.{0}} (hu : MeagreUniformityEqAleph1In K.carrier) :
    K.Witnesses (meagreUniformityNumber = ℵ₁) :=
  of_sentence (R := MeagreUniformityEqAleph1In) exists_meagreUniformity_sentence
    meagreUniformityEqAleph1In_univ_iff hu

/-- A model of the row bounds with the two category properties certifies their conjunction. -/
theorem positive_certificate (K : CTM.{0}) (hp : PrincipleIn K.carrier)
    (hc : HasInjectionIn K.carrier (powersetIn K.carrier ZFSet.omega) (aleph2In K.carrier))
    (hu : MeagreUniformityEqAleph1In K.carrier) (hv : ¬ MeagreCoveringEqAleph1In K.carrier) :
    Nonempty (ConsistentWithZFC (Hypothesis ∧ meagreUniformityNumber = ℵ₁ ∧
      ℵ₁ < meagreCoveringNumber)) := by
  have h₁ : K.Witnesses Principle := of_sentence PrincipleIn.hasSentence PrincipleIn.univ_iff hp
  have h₂ := of_sentence (M := K) continuum_le_hasSentence continuum_le_univ_iff hc
  have h₃ : K.Witnesses (ℵ₁ < meagreCoveringNumber) :=
    of_sentence (HasSentence.not (Q := MeagreCoveringEqAleph1In) exists_meagreCovering_sentence)
      ((not_congr meagreCoveringEqAleph1In_univ_iff).trans
        ⟨fun h ↦ lt_of_le_of_ne aleph_one_le_meagreCoveringNumber (Ne.symm h), fun h ↦ h.ne'⟩) hv
  exact ((h₁.and h₂).and ((uniformity hu).and h₃)).consistent

/-- The Cohen extension witnessing the trace hypothesis also has non(ℳ) = ℵ₁. -/
theorem negative_certificate :
    Nonempty (ConsistentWithZFC (SetTheory.CohenRowTraces.Hypothesis ∧
      meagreUniformityNumber = ℵ₁)) := by
  obtain ⟨M, -, hgch, -, -⟩ := exists_ctm_constructible.{0}
  let P := CohenSymmetry.Add M.carrier
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let K := M.extend P hG
  obtain ⟨ht, hc, hv⟩ := CohenRowTraces.joint_extension M hgch hG
  have h : K.Witnesses SetTheory.CohenRowTraces.Hypothesis :=
    ⟨CohenRowTraces.independent.toConsistentWithZFC,
      (CohenRowTraces.exists_sentence.choose_spec.2 K.carrier).mpr ht,
      satisfies_continuumEqAleph2Sentence_iff.mpr hc,
      fun hcov ↦ hv ((meagreCoveringEqAleph1Sentence_iff K.carrier).mp hcov)⟩
  have hu : MeagreUniformityEqAleph1In K.carrier :=
    cohenPoset_meagreUniformityEqAleph1In M aleph2In_mem
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In) hG
  exact (h.and (uniformity hu)).consistent

assert_standard_axioms positive_certificate
assert_standard_axioms negative_certificate

end TopologyByExample.Forcing.RowBounds
