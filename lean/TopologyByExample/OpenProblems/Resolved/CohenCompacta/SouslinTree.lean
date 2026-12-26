/-
Copyright (c) 2026 Deklan Webster, 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Model
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.Forcing.Examples.ModelProfiles
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.AxiomConsistency

/-!
# A binary Souslin tree alongside simultaneous splitting

Add ℵ₂ Cohen reals over the constructible model. The argument of
`CohenCompacta.Model` gives the splitting principle in this extension.
A normal binary Souslin tree supplied by diamond in the ground model
remains such a tree after forcing. The old infinite subsets of the
naturals remain a splitting family of size ℵ₁.

The construction adapts Deklan Webster's Cohen model proof.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.Forcing.SmallSplitting

open TransitiveModel

/-- The Cohen hypothesis (2^ℵ₁ = 𝔠 and simultaneous splitting), a normal binary Souslin tree,
and splitting number ℵ₁. -/
@[expose] public def CohenTreeHypothesis : Prop :=
  CohenHypothesis ∧ SuslinLine.ExistsBinarySouslinTree ∧
    CardinalCharacteristics.splittingNumber = Cardinal.aleph 1

private theorem model_with_tree :
    ∃ N : CTM.{0}, (PowerAleph1EqContinuumIn N.carrier ∧ Principle N.carrier) ∧
      ExistsBinarySouslinTreeIn N.carrier ∧ SplittingNumberEqAleph1In N.carrier := by
  obtain ⟨M, _, hgch, _, hd⟩ := exists_ctm_constructible.{0}
  obtain ⟨T, ht, htree⟩ := diamondIn_implies_existsBinarySouslinTreeIn hd
  have hk := aleph2In_mem (M := M.carrier)
  let P := cohenPoset M.carrier (aleph2In M.carrier) hk
  obtain ⟨G, hg, _⟩ := exists_generic M P P.one_mem_P
  refine ⟨M.extend P hg, ?_, ⟨T, subset_genericExtension P hg.one_mem ht,
    cohenPoset_preserves_binarySouslinTree M hk hg ht htree⟩,
    cohenPoset_preserves_splitting_aleph1 M (gchIn_implies_chIn hgch) hk hg⟩
  obtain ⟨hc, hp, -⟩ := cohenPoset_aleph2_cardinal_axioms M hgch hg
  unfold ContinuumEqAleph2In at hc
  rw [ccc_aleph2In_eq M P (cohenPoset_hasCCC hk) hg] at hc
  exact ⟨hp, principle_extension M hk hg hc.1 hc.2⟩

/-- The splitting hypothesis and the existence of a normal binary Souslin
tree hold in the same model of ZFC. -/
public noncomputable def consistentWithTree : ConsistentWithZFC CohenTreeHypothesis :=
  Classical.choice <| by
    obtain ⟨φ, hφ, h⟩ := exists_sentence
    obtain ⟨N, ⟨hp, hs⟩, ht, hc⟩ := model_with_tree
    refine ⟨⟨(powerAleph1EqContinuumSentence.and φ).and
      (existsBinarySouslinTreeSentence.and splittingNumberEqAleph1Sentence),
      ?_, and_congr (and_congr satisfies_powerAleph1EqContinuumSentence_iff (h _))
        (and_congr satisfies_existsBinarySouslinTreeSentence_univ_iff
          satisfies_splittingNumberEqAleph1Sentence_univ_iff), N,
      ⟨satisfies_powerAleph1EqContinuumSentence_iff.mpr hp, (h _).mpr hs⟩,
      satisfies_existsBinarySouslinTreeSentence_iff.mpr ht,
      satisfies_splittingNumberEqAleph1Sentence_iff.mpr hc⟩⟩
    change max (max _ _) (max _ _) = 0
    rw [isSentence_powerAleph1EqContinuumSentence, hφ, isSentence_existsBinarySouslinTreeSentence,
      isSentence_splittingNumberEqAleph1Sentence]
    rfl

end TopologyByExample.Forcing.SmallSplitting
