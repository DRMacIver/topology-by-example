/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.Diamond
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.OpenProblems.Conditional.UnderDiamond
public import TopologyByExample.OpenProblems.Conditional.UnderMartinsAxiom

/-!
# Twelve perfectly normal frontier problems split by diamond and `MA(ℵ₁)`

For each of the frontier problems TBE-OP-4862 to TBE-OP-4867, TBE-OP-4871, TBE-OP-4872 and
TBE-OP-4826 to TBE-OP-4829, this file packages a `SplitByConsistentHypotheses` certificate with
positive hypothesis Jensen's diamond principle `◊` and negative hypothesis Martin's axiom for
`ℵ₁`. Each certificate records:

* a Lean proof that the statement holds under `◊`
  (`TopologyByExample.OpenProblems.Conditional.UnderDiamond`);
* a Lean proof that the statement fails under `MA(ℵ₁)`
  (`TopologyByExample.OpenProblems.Conditional.UnderMartinsAxiom`);
* certificates that both hypotheses are consistent with ZFC, as set-theoretic sentences faithful
  to the Lean propositions when read in the ambient universe `ZFSet.{0}`
  (`diamondIndependentOfZFC`, `martinAxiomAleph1IndependentOfZFC`).

What a certificate licenses is exactly this: the statement holds under `◊` and fails under
`MA(ℵ₁)`, and each of the two hypotheses is certified consistent with ZFC. It is **not** a proof
that any set-theoretic sentence expressing the statement is independent of ZFC: the two
implications are theorems of Lean's type theory about Lean's one universe, not derivations in
ZFC. Nor does it show that Lean leaves the statement undecided, since a sentence true in a
countable transitive model can fail in `ZFSet.{0}`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Conditional

open TopologyByExample.Forcing TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-4862 (a perfectly normal, countably compact, non-Lindelöf space) holds under `◊` and
fails under `MA(ℵ₁)`; both hypotheses are certified consistent with ZFC as sentences faithful at
the ambient universe. This is not a proof that the statement is independent of ZFC, nor that Lean
leaves it undecided. -/
def frontier08Split :
    SplitByConsistentHypotheses OtherPropsFrontier08T6AndNotLindelofAndCountCompact where
  pos := OrdinalCombinatorics.Diamond
  neg := SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)
  posConsistent := diamondIndependentOfZFC.toConsistentWithZFC
  negConsistent := martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC
  of_pos := frontier08_of_diamond
  not_of_neg := not_frontier08_of_maAlephOne

/-- TBE-OP-4863 (a perfectly normal, sequentially compact, non-Lindelöf space) holds under `◊` and
fails under `MA(ℵ₁)`; both hypotheses are certified consistent with ZFC as sentences faithful at
the ambient universe. This is not a proof that the statement is independent of ZFC, nor that Lean
leaves it undecided. -/
def frontier09Split :
    SplitByConsistentHypotheses OtherPropsFrontier09T6AndNotLindelofAndSeqCompact where
  pos := OrdinalCombinatorics.Diamond
  neg := SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)
  posConsistent := diamondIndependentOfZFC.toConsistentWithZFC
  negConsistent := martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC
  of_pos := frontier09_of_diamond
  not_of_neg := not_frontier09_of_maAlephOne

/-- TBE-OP-4864 (a perfectly normal, countably compact, non-compact space) holds under `◊` and
fails under `MA(ℵ₁)`; both hypotheses are certified consistent with ZFC as sentences faithful at
the ambient universe. This is not a proof that the statement is independent of ZFC, nor that Lean
leaves it undecided. -/
def frontier10Split :
    SplitByConsistentHypotheses OtherPropsFrontier10T6AndNotCompactAndCountCompact where
  pos := OrdinalCombinatorics.Diamond
  neg := SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)
  posConsistent := diamondIndependentOfZFC.toConsistentWithZFC
  negConsistent := martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC
  of_pos := frontier10_of_diamond
  not_of_neg := not_frontier10_of_maAlephOne

/-- TBE-OP-4865 (a perfectly normal, sequentially compact, non-compact space) holds under `◊` and
fails under `MA(ℵ₁)`; both hypotheses are certified consistent with ZFC as sentences faithful at
the ambient universe. This is not a proof that the statement is independent of ZFC, nor that Lean
leaves it undecided. -/
def frontier11Split :
    SplitByConsistentHypotheses OtherPropsFrontier11T6AndNotCompactAndSeqCompact where
  pos := OrdinalCombinatorics.Diamond
  neg := SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)
  posConsistent := diamondIndependentOfZFC.toConsistentWithZFC
  negConsistent := martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC
  of_pos := frontier11_of_diamond
  not_of_neg := not_frontier11_of_maAlephOne

/-- TBE-OP-4866 (a perfectly normal, countably compact, non-σ-compact space) holds under `◊` and
fails under `MA(ℵ₁)`; both hypotheses are certified consistent with ZFC as sentences faithful at
the ambient universe. This is not a proof that the statement is independent of ZFC, nor that Lean
leaves it undecided. -/
def frontier12Split :
    SplitByConsistentHypotheses OtherPropsFrontier12T6AndNotSigmaCompactAndCountCompact where
  pos := OrdinalCombinatorics.Diamond
  neg := SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)
  posConsistent := diamondIndependentOfZFC.toConsistentWithZFC
  negConsistent := martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC
  of_pos := frontier12_of_diamond
  not_of_neg := not_frontier12_of_maAlephOne

/-- TBE-OP-4867 (a perfectly normal, sequentially compact, non-σ-compact space) holds under `◊`
and fails under `MA(ℵ₁)`; both hypotheses are certified consistent with ZFC as sentences faithful
at the ambient universe. This is not a proof that the statement is independent of ZFC, nor that
Lean leaves it undecided. -/
def frontier13Split :
    SplitByConsistentHypotheses OtherPropsFrontier13T6AndNotSigmaCompactAndSeqCompact where
  pos := OrdinalCombinatorics.Diamond
  neg := SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)
  posConsistent := diamondIndependentOfZFC.toConsistentWithZFC
  negConsistent := martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC
  of_pos := frontier13_of_diamond
  not_of_neg := not_frontier13_of_maAlephOne

/-- TBE-OP-4871 (a perfectly normal, countably compact space that is not weakly locally compact)
holds under `◊` and fails under `MA(ℵ₁)`; both hypotheses are certified consistent with ZFC as
sentences faithful at the ambient universe. This is not a proof that the statement is independent
of ZFC, nor that Lean leaves it undecided. -/
def frontier20Split :
    SplitByConsistentHypotheses OtherPropsFrontier20T6AndCountCompactAndNotWlc where
  pos := OrdinalCombinatorics.Diamond
  neg := SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)
  posConsistent := diamondIndependentOfZFC.toConsistentWithZFC
  negConsistent := martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC
  of_pos := frontier20_of_diamond
  not_of_neg := not_frontier20_of_maAlephOne

/-- TBE-OP-4872 (a perfectly normal, sequentially compact space that is not weakly locally
compact) holds under `◊` and fails under `MA(ℵ₁)`; both hypotheses are certified consistent with
ZFC as sentences faithful at the ambient universe. This is not a proof that the statement is
independent of ZFC, nor that Lean leaves it undecided. -/
def frontier21Split :
    SplitByConsistentHypotheses OtherPropsFrontier21T6AndSeqCompactAndNotWlc where
  pos := OrdinalCombinatorics.Diamond
  neg := SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)
  posConsistent := diamondIndependentOfZFC.toConsistentWithZFC
  negConsistent := martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC
  of_pos := frontier21_of_diamond
  not_of_neg := not_frontier21_of_maAlephOne

/-- TBE-OP-4827 (a perfectly normal, countably compact, non-separable space) holds under `◊` and
fails under `MA(ℵ₁)`; both hypotheses are certified consistent with ZFC as sentences faithful at
the ambient universe. This is not a proof that the statement is independent of ZFC, nor that Lean
leaves it undecided. -/
def frontier18Split :
    SplitByConsistentHypotheses OtherPropsFrontier18T6AndNotSeparableAndCountCompact where
  pos := OrdinalCombinatorics.Diamond
  neg := SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)
  posConsistent := diamondIndependentOfZFC.toConsistentWithZFC
  negConsistent := martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC
  of_pos := frontier18_of_diamond
  not_of_neg := not_frontier18_of_maAlephOne

/-- TBE-OP-4828 (a perfectly normal, sequentially compact, non-separable space) holds under `◊`
and fails under `MA(ℵ₁)`; both hypotheses are certified consistent with ZFC as sentences faithful
at the ambient universe. This is not a proof that the statement is independent of ZFC, nor that
Lean leaves it undecided. -/
def frontier19Split :
    SplitByConsistentHypotheses OtherPropsFrontier19T6AndNotSeparableAndSeqCompact where
  pos := OrdinalCombinatorics.Diamond
  neg := SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)
  posConsistent := diamondIndependentOfZFC.toConsistentWithZFC
  negConsistent := martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC
  of_pos := frontier19_of_diamond
  not_of_neg := not_frontier19_of_maAlephOne

/-- TBE-OP-4829 (a perfectly normal, compact, non-separable space) holds under `◊` and fails under
`MA(ℵ₁)`; both hypotheses are certified consistent with ZFC as sentences faithful at the ambient
universe. This is not a proof that the statement is independent of ZFC, nor that Lean leaves it
undecided. -/
def frontier23Split :
    SplitByConsistentHypotheses OtherPropsFrontier23T6AndNotSeparableAndCompact where
  pos := OrdinalCombinatorics.Diamond
  neg := SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)
  posConsistent := diamondIndependentOfZFC.toConsistentWithZFC
  negConsistent := martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC
  of_pos := frontier23_of_diamond
  not_of_neg := not_frontier23_of_maAlephOne

/-- TBE-OP-4826 (a perfectly normal, σ-compact, non-separable space) holds under `◊` and fails
under `MA(ℵ₁)`; both hypotheses are certified consistent with ZFC as sentences faithful at the
ambient universe. This is not a proof that the statement is independent of ZFC, nor that Lean
leaves it undecided. -/
def frontier14Split :
    SplitByConsistentHypotheses OtherPropsFrontier14T6AndNotSeparableAndSigmaCompact where
  pos := OrdinalCombinatorics.Diamond
  neg := SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)
  posConsistent := diamondIndependentOfZFC.toConsistentWithZFC
  negConsistent := martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC
  of_pos := frontier14_of_diamond
  not_of_neg := not_frontier14_of_maAlephOne

end TopologyByExample.OpenProblems.Conditional
