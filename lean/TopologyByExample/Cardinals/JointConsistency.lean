/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.JointIteration
public import TopologyByExample.Forcing.Examples.JointPreservation
public import TopologyByExample.Cardinals.GchConsistency
public import TopologyByExample.Cardinals.CoreCoverage

/-!
# A single model for all the hypotheses in the GCH classification

Start with both first-countable witnesses and GCH. Add three higher
Souslin trees in descending order, preserving the two witnesses at every
step. The final countable transitive model satisfies the conjunction
of the four closed sentences.

The consistency certificate concerns this conjunction. The classification
of the 304 profiles is a Lean consequence of the four hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- The four hypotheses hold in one countable transitive model of ZFC. -/
theorem exists_ctm_gch_higherSouslinTrees123_bucketD :
    ∃ M : CTM.{u}, GCHIn M.carrier ∧ ExistsHigherSouslinTrees123In M.carrier ∧
      ExistsBucketD1WitnessIn M.carrier ∧ ExistsBucketD2WitnessIn M.carrier := by
  obtain ⟨M, hg, hd⟩ := exists_ctm_gch_bucketD.{u}
  have hpres : PreservedByHigherSouslin fun N : CTM.{u} ↦
      ExistsBucketD1WitnessIn N.carrier ∧ ExistsBucketD2WitnessIn N.carrier := by
    intro N hGCH κ hκM hκReg hω G P hG hD
    exact higherSouslinPoset_preserves_bucketD N hGCH hκM hκReg hω hG hD.1 hD.2
  exact hpres.add_trees123 M hg hd

/-- One closed sentence expressing the joint hypotheses. -/
def gchHigherSouslinBucketDSentence : ZFFormula :=
  gchSentence.and (existsHigherSouslinTrees123Sentence.and
    (existsBucketD1Sentence.and existsBucketD2Sentence))

theorem isSentence_gchHigherSouslinBucketDSentence :
    gchHigherSouslinBucketDSentence.IsSentence := rfl

/-- Interpretation of the joint sentence inside a transitive model. -/
theorem satisfies_gchHigherSouslinBucketDSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M gchHigherSouslinBucketDSentence ↔
      GCHIn M ∧ ExistsHigherSouslinTrees123In M ∧
        ExistsBucketD1WitnessIn M ∧ ExistsBucketD2WitnessIn M := by
  simp only [gchHigherSouslinBucketDSentence, Satisfies, Realize]
  exact and_congr satisfies_gchSentence_iff
    (and_congr satisfies_existsHigherSouslinTrees123Sentence_iff
      (and_congr (satisfies_existsBucketD1Sentence_iff M)
        (satisfies_existsBucketD2Sentence_iff M)))

/-- A simultaneous realisation of all four closed sentences. -/
theorem exists_ctm_satisfies_gchHigherSouslinBucketDSentence :
    ∃ M : CTM.{u}, Satisfies M.carrier gchHigherSouslinBucketDSentence := by
  obtain ⟨M, h⟩ := exists_ctm_gch_higherSouslinTrees123_bucketD.{u}
  exact ⟨M, satisfies_gchHigherSouslinBucketDSentence_iff.mpr h⟩

/-- The ZFC calculus does not refute the conjunction of the four hypotheses. -/
theorem not_provable_not_gchHigherSouslinBucketDSentence :
    ¬ Provable zfcTheory (.not gchHigherSouslinBucketDSentence) :=
  not_provable_not_of_exists_ctm exists_ctm_satisfies_gchHigherSouslinBucketDSentence.{0}

assert_standard_axioms not_provable_not_gchHigherSouslinBucketDSentence
assert_standard_axioms exists_ctm_gch_higherSouslinTrees123_bucketD
assert_standard_axioms exists_ctm_satisfies_gchHigherSouslinBucketDSentence

end TopologyByExample.Forcing

namespace TopologyByExample.Cardinals

open TopologyByExample.Forcing

/-- In the ambient universe the joint sentence expresses exactly the four
hypotheses used in the original constructions. -/
theorem satisfies_gchHigherSouslinBucketDSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) gchHigherSouslinBucketDSentence ↔
      GCH.{0} ∧ ExistsHigherSouslinTrees123 ∧ ExistsBucketD1Witness ∧ ExistsBucketD2Witness :=
  satisfies_gchHigherSouslinBucketDSentence_iff.trans
    (and_congr gchIn_univ_iff (and_congr existsHigherSouslinTrees123In_univ_iff
      (and_congr existsBucketD1WitnessIn_univ_iff existsBucketD2WitnessIn_univ_iff)))

/-- Joint consistency of GCH, the three higher Souslin trees and both
first-countable witnesses. -/
def gchAndHigherSouslinTrees123AndBucketDConsistentWithZFC :
    ConsistentWithZFC (GCH.{0} ∧ ExistsHigherSouslinTrees123 ∧
      ExistsBucketD1Witness ∧ ExistsBucketD2Witness) where
  sentence := gchHigherSouslinBucketDSentence
  isSentence := isSentence_gchHigherSouslinBucketDSentence
  faithful := satisfies_gchHigherSouslinBucketDSentence_univ_iff
  model := exists_ctm_satisfies_gchHigherSouslinBucketDSentence.{0}

/-- Only the first of the two base systems is required to reach the GCH bound. -/
theorem Coverage.exact_of_base_system (hg : GCH.{0}) (h₁ : ExistsBucketD1Witness) :
    realisedRows.ncard = 304 ∧ ∀ r : Rank8, Coverage.Realised r ↔ r ∈ gchCandidates := by
  have hw := Coverage.smallDegree_realised (ch_of_gch hg) h₁
  exact ⟨(Coverage.core_exact hg).mpr hw, fun _ ↦ Coverage.realised_iff hg hw⟩

/-- The joint hypotheses give precisely the 304 profiles on the GCH list. -/
theorem Coverage.joint_exact
    (h : GCH.{0} ∧ ExistsHigherSouslinTrees123 ∧ ExistsBucketD1Witness ∧ ExistsBucketD2Witness) :
    realisedRows.ncard = 304 ∧ ∀ r : Rank8, Coverage.Realised r ↔ r ∈ gchCandidates := by
  exact Coverage.exact_of_base_system h.1 h.2.2.1

assert_standard_axioms Coverage.exact_of_base_system
assert_standard_axioms gchAndHigherSouslinTrees123AndBucketDConsistentWithZFC
assert_standard_axioms Coverage.joint_exact

end TopologyByExample.Cardinals
