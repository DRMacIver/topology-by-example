/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Universal
public import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.OpenProblems.Resolved.UniversalBridge
import TopologyByExample.OpenProblems.Resolved.UniversalModel

/-!
# TBE-OP-0579: consistently there is no universal space of continuous functions

It is consistent with ZFC that 𝔠 = ℵ₂ and that some tree of size ℵ₁ has 2^ℵ₁ > ℵ₂ branches, where
2^ℵ₁ has cofinality ℵ₂. Under this hypothesis no compact Hausdorff space K of weight at most 𝔠 has
a copy of C(L) in C(K) for each compact Hausdorff space L of weight at most 𝔠. This is the
consistency result of C. Brech and P. Koszmider, *On universal Banach spaces of density
continuum*, Israel J. Math. 190 (2012), 93–110.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.UniversalCompacta

open Forcing

/-- The continuum is ℵ₂, and some tree of size ℵ₁ has 2^ℵ₁ > ℵ₂ branches forming a union of ℵ₂
smaller sets. -/
@[expose] def Hypothesis : Prop := 𝔠 = (ℵ_ 2 : Cardinal.{0}) ∧ BranchCover

/-- The principle about branches is expressed by a sentence with a countable transitive model. -/
noncomputable def branchCoverConsistent : ConsistentWithZFC BranchCover where
  sentence := exists_sentence.{0}.choose
  isSentence := exists_sentence.{0}.choose_spec.1
  faithful := (exists_sentence.{0}.choose_spec.2 _).trans coverIn_univ_iff
  model := by
    obtain ⟨N, h, -⟩ := exists_ctm_cover.{0}
    exact ⟨N, (exists_sentence.{0}.choose_spec.2 _).mpr h⟩

/-- The hypothesis is consistent with ZFC. -/
noncomputable def hypothesisConsistent : ConsistentWithZFC Hypothesis :=
  continuumEqAleph2IndependentOfZFC.toConsistentWithZFC.and branchCoverConsistent <| by
    obtain ⟨N, h, hc⟩ := exists_ctm_cover.{0}
    exact ⟨N, satisfies_continuumEqAleph2Sentence_iff.mpr hc,
      (exists_sentence.{0}.choose_spec.2 _).mpr h⟩

/-- **TBE-OP-0579.** Under a hypothesis consistent with ZFC there is no compact Hausdorff space K
of weight at most 𝔠 such that every C(L), for L compact Hausdorff of weight at most 𝔠, embeds
into C(K). -/
theorem op0579 (h : Hypothesis) :
    ¬ CompactaAndHomogeneity.KoszmiderUniversalCompactumWeightC :=
  not_universal h.1 h.2

end TopologyByExample.OpenProblems.Resolved.UniversalCompacta
