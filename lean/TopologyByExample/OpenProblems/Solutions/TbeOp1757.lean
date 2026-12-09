/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1757.Transfer
public import TopologyByExample.OpenProblems.Solutions.TbeOp1003.Necessity

/-!
# TBE-OP-1757: null-additivity transfers from `[0, 1]` to the Cantor space

Tsaban's survey of selection principles in *Open Problems in Topology II* (Chapter 9,
Problem 12.6, null-additive part) asks: if `X ⊆ [0, 1]` is null-additive in `ℝ`, is the set of
binary expansions of the points of `X` null-additive in the Cantor group `({0, 1}^ℕ, xor)`?
The statement takes both expansions of each dyadic rational; since null-additivity passes to
subsets, this also covers any choice of one expansion per point. The answer is yes by
Corollary 5.2 of O. Zindulka, *Null-additive sets and packing measures* (preprint,
arXiv:2610.05283; read directly), which he derives from his characterization of null-additive
subsets of `2^ω` and of `ℝ` as the sets of strict measure zero (Theorem 5.1).

The proof here is not a formalization of Zindulka's argument: it goes through a box-counting
property instead of his packing measures and Hausdorff measures of products:

* a null-additive set of reals is box-null (`TbeOp1003.isBoxNull_of_nullAdditive`, from the
  machinery written for TBE-OP-1003, following Shelah's characterization of null-additive sets
  with our own construction for the reals);
* the set of binary expansions of a box-null set of reals is box-null in the Cantor space
  (`cantorBoxNull_expansions`; Zindulka's counting step for Corollary 5.2: a ball of radius `2⁻ᴸ`
  meets at most three classes of expansions modulo their first `L` digits);
* box-null subsets of the Cantor space are null-additive (`isCantorNull_xor_of_cantorBoxNull`; a
  direct Borel–Cantelli argument of our own, in place of Zindulka's (i) ⇒ (iii) ⇒ (ii) of
  Theorem 5.1 through Hausdorff measure of products).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Opit2Ch01To17
open TopologyByExample.OpenProblems.Solutions.TbeOp1003 (isBoxNull_of_nullAdditive)

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1757

/-- **TBE-OP-1757** holds: if `X ⊆ [0, 1]` is null-additive in `ℝ`, then the set of all binary
expansions of the points of `X` is null-additive in `{0, 1}^ℕ` under coordinatewise xor. -/
theorem proved : TsabanNullAdditiveRealToCantor := by
  intro X _ hX Xc N hN
  exact isCantorNull_xor_of_cantorBoxNull
    (cantorBoxNull_expansions (isBoxNull_of_nullAdditive fun M hM => hX M hM)) hN

end TopologyByExample.OpenProblems.Solutions.TbeOp1757
