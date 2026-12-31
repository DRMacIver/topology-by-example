/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.Principle
public import TopologyByExample.Forcing.Certificates.Sentence
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.Forcing.RandomFree.Models
import TopologyByExample.OpenProblems.Resolved.PorterWoodsMonkSetTheory

/-!
# No compact L-space with a small bounding number

In the random extension preserving the unbounded family, every relation
on the first uncountable ordinal has an uncountable free set or an
uncountable set whose finite subsets have upper bounds. This precludes
nonseparable perfectly normal compacta even though the bounding number
is still the first uncountable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Cardinal

public section

namespace TopologyByExample.OpenProblems.Resolved.SmallBoundingFree

open Forcing

/-- The joint hypothesis used to disprove the implication. -/
@[expose] def Hypothesis : Prop :=
  CardinalCharacteristics.boundingNumber = ℵ₁ ∧ FreeOrBoundedIn (Set.univ : Set ZFSet.{0})

private theorem witnessed : ∃ M : CTM.{0}, M.Witnesses Hypothesis := by
  obtain ⟨M, hp, hf, -⟩ := RandomFree.exists_keeping_free.{0} true
  have hb : BoundingNumberEqAleph1In M.carrier := by
    by_contra hn
    exact Bool.false_ne_true (hp.largeBounding.mpr hn)
  exact ⟨M, .and
    ⟨boundingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC,
      satisfies_boundingNumberEqAleph1Sentence_iff.mpr hb⟩
    (.of_sentence FreeOrBoundedIn.exists_sentence Iff.rfl hf)⟩

/-- Both hypotheses hold in the same random extension. -/
noncomputable def consistent : ConsistentWithZFC Hypothesis :=
  Classical.choice (let ⟨_, h⟩ := witnessed; h.consistent)

/-- TBE-OP-0949. Separability of perfectly normal compact Hausdorff spaces
does not force the bounding number above the first uncountable cardinal. -/
theorem not_implication (h : Hypothesis) :
    ¬ PorterWoodsMonkSetTheory.CompactPerfectlyNormalSeparableImpliesBoundingGtAlephOne := by
  intro himp
  have hl := himp fun _ _ _ _ _ ↦ h.2.freeOrBounded.separableSpace_of_perfectlyNormal
  rw [Solutions.TbeOp0511.boundingNumber_eq, h.1] at hl
  exact lt_irrefl _ hl

end TopologyByExample.OpenProblems.Resolved.SmallBoundingFree
