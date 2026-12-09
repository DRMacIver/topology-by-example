/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.OpenProblems.Solutions.TbeOp1003.Necessity

/-!
# TBE-OP-1003: products of null-additive sets of reals are null-additive in the plane

Tsaban's survey of selection principles (Problem 12.5, measure part) asks whether `X × Y` is
null-additive in `ℝ × ℝ` whenever `X, Y ⊆ ℝ` are null-additive in `ℝ`. T. Weiss proved that it is,
in ZFC (*Addendum to "On meager additive and null additive sets in the Cantor space 2^ω and in
ℝ"*, Bull. Pol. Acad. Sci. Math. 62 (2014), 1–9, Theorem 13; read directly). O. Zindulka
(*Null-additive sets and packing measures*, preprint, arXiv:2610.05283, Theorem 5.1 and
Corollary 6.12; read directly) obtains it again through a covering characterization of
null-additive sets; for subsets of the line his Theorem 5.1 uses Weiss's Addendum.

The Lean proof is not a formalization of either published proof: it is our own route to
Weiss's theorem, through a covering property close to Zindulka's. `IsBoxNull X` says that for
all scales `δ k > 0` and all bounds `B k → ∞`, `X` is a countable union of pieces each covered,
for all large `k`, by at most `B k` balls of radius `δ k`.

* Necessity (`isBoxNull_of_nullAdditive`): a null-additive set of reals is box-null. Our proof
  adapts to the reals the scheme of Shelah's characterization of null-additive sets (S. Shelah,
  *Every null-additive set is meager-additive*, arXiv:math/9406228, Lemma 10; read directly),
  with a construction of our own (the gadgets of `Gadget`) to deal with carries, in place of the
  prime-radix argument of Weiss's Theorem 1, and finishes with the counting step of Zindulka's
  proof of Theorem 5.1.
* Sufficiency and products (`nullAdditiveProduct_of_isBoxNull`): products of box-null sets are
  box-null in the plane, and box-null sets of the plane are null-additive; a direct
  Borel–Cantelli argument of our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003

/-- **TBE-OP-1003** holds: if `X, Y ⊆ ℝ` are null-additive, then `X × Y` is null-additive in
`ℝ × ℝ`. -/
theorem proved : SelectionAndReals.NullAdditiveProductClosed := by
  rw [nullAdditiveProductClosed_iff]
  intro X Y hX hY N hN
  exact nullAdditiveProduct_of_isBoxNull (isBoxNull_of_nullAdditive hX)
    (isBoxNull_of_nullAdditive hY) hN

end TopologyByExample.OpenProblems.Solutions.TbeOp1003
