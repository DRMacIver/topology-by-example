/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Closure
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff

/-!
# A sufficient condition for completely normal small compacta with no convergent sequences

A colouring that splits the directions of two countable selections at a time
supplies the required example when `2 ^ ℵ₁ = 𝔠`. The forcing argument provides
this colouring via a principle about countable relations on reals.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal

namespace TopologyByExample.BinarySplitting

/-- The cardinal arithmetic and combinatorial hypotheses together. -/
def Hypothesis : Prop :=
  (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠 ∧ ∃ D : Colouring, D.SelectionPrinciple

/-- The full example under the indicated combinatorial hypothesis. -/
theorem example_of_hypothesis (h : Hypothesis) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      CardinalityAtMostContinuum X ∧ ¬ SeqCompactSpace X ∧ CompletelyNormalSpace X ∧
      HereditarilySeparableSpace X ∧ ¬ HasNontrivialConvergentSequence X := by
  obtain ⟨hcard, D, hs⟩ := h
  let V := D.chart
  have hr := D.reflection hs
  let _ := V.topology
  exact ⟨Branch, V.topology, V.compact, V.embedding.t2Space,
    (card_branch.trans hcard).le, V.not_seqCompact V.embedding hr,
    V.completelyNormal V.embedding hr, V.hereditarilySeparable V.embedding hr,
    V.noConvergentSequence V.embedding hr⟩

/-- TBE-OP-4532 follows under the joint hypothesis. -/
theorem chFrontier12_of_hypothesis (h : Hypothesis) :
    OpenProblems.FrontierMined.ChFrontier12CardLeCAndNotSeqCompactAndT5 := by
  obtain ⟨X, t, hc, ht, hs, hn, h₅, _⟩ := example_of_hypothesis h
  exact ⟨X, t, hc, ht, hs, hn, h₅⟩

/-- A sufficient condition involving only countable relations on reals and
cardinal arithmetic. -/
def RealHypothesis : Prop :=
  (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠 ∧ ∃ S : Rows, S.Splitting

/-- The real splitting principle supplies all the branch data. -/
theorem hypothesis_of_reals (h : RealHypothesis) : Hypothesis := by
  obtain ⟨hc, S, hs⟩ := h
  exact ⟨hc, S.exists_colouring hs hc⟩

/-- TBE-OP-4532 under the splitting principle for subsets of the reals. -/
theorem chFrontier12_of_reals (h : RealHypothesis) :
    OpenProblems.FrontierMined.ChFrontier12CardLeCAndNotSeqCompactAndT5 :=
  chFrontier12_of_hypothesis (hypothesis_of_reals h)

end TopologyByExample.BinarySplitting
