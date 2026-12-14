/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.Theorems.CompactAbelian.DeterminedIffMetrizable
public import TopologyByExample.OpenProblems.Solutions.TbeOp2831.NullSets
public import TopologyByExample.OpenProblems.Solutions.TbeOp2831.ProductWeight

/-!
# TBE-OP-2831: determined compact abelian groups and the uniformity of the null ideal

TBE-OP-2831 (Comfort, Question 5.5, with `κ = non(N)`) asks whether a compact Hausdorff abelian
group is determined exactly when its weight is below `non(N)`, the least cardinality of a
non-null set of reals. By the theorem of Hernández, Macario and Trigos-Arrieta (with the
converse of Chasco and Außenhofer), a compact Hausdorff abelian group is determined exactly when
its weight is below `ℵ₁` (`isDeterminedAbelianGroup_iff_topWeight_lt_aleph_one`). So the
statement amounts to `non(N) = ℵ₁`, and this file packages a `SplitByConsistentHypotheses`
certificate with positive hypothesis the continuum hypothesis and negative hypothesis Martin's
axiom for `ℵ₁`.

* Under CH, `ℵ₁ ≤ non(N) ≤ 𝔠 = ℵ₁`, so the statement is the theorem just quoted (`of_ch`).
* Under `MA(ℵ₁)`, every set of at most `ℵ₁` reals is null, so `ℵ₁ < non(N)`; the product `𝕋^{ω₁}` of
  `ℵ₁` circles has weight exactly `ℵ₁ < non(N)` but is not determined (`not_of_maAlephOne`).
* Both hypotheses are certified consistent with ZFC, as set-theoretic sentences faithful to the
  Lean propositions when read in the ambient universe `ZFSet.{0}` (`split`).

What the certificate licenses is exactly this: the statement holds under CH and fails under
`MA(ℵ₁)`, and each of the two hypotheses is certified consistent with ZFC. It is **not** a proof
that any set-theoretic sentence expressing the statement is independent of ZFC: the two
implications are theorems of Lean's type theory about Lean's one universe, not derivations in
ZFC. Nor does it show that Lean leaves the statement undecided, since a sentence true in a
countable transitive model can fail in `ZFSet.{0}`.

The characterization of determined compact abelian groups is an existing library theorem. The
set-theoretic inputs (`ℵ₁ ≤ non(N) ≤ 𝔠`; under `MA(ℵ₁)` every set of at most `ℵ₁` reals is
null, by Rothberger's argument for `cov(M) ≤ non(N)`) and the weight of `𝕋^{ω₁}` are standard
facts, written out here by the agents; no source was read in writing this file. Not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2831

open TopologyByExample.Forcing TopologyByExample.OpenProblems.Opit2Ch38To55 Cardinal

/-- TBE-OP-2831 holds under the continuum hypothesis: then `non(N) = ℵ₁`, and a compact
Hausdorff abelian group is determined exactly when its weight is below `ℵ₁`. -/
theorem of_ch (hCH : Cardinal.continuum.{0} = aleph 1) :
    ComfortDeterminedCompactAbelianIffWeightLtNonNull := by
  intro G _ _ hG h2 hc
  rw [nonNullCardinal_eq_aleph_one_of_ch hCH]
  exact CompactAbelian.isDeterminedAbelianGroup_iff_topWeight_lt_aleph_one

/-- TBE-OP-2831 fails under `MA(ℵ₁)`: then `ℵ₁ < non(N)`, and the product of `ℵ₁` circles has
weight `ℵ₁ < non(N)` but, having uncountable weight, is not determined. -/
theorem not_of_maAlephOne (hMA : SetTheory.MartinsAxiomKappa (aleph 1)) :
    ¬ ComfortDeterminedCompactAbelianIffWeightLtNonNull := by
  intro h
  have hlt : topWeight Torus < nonNullCardinal :=
    topWeight_eq_aleph_one ▸ aleph_one_lt_nonNullCardinal_of_maAlephOne hMA
  have hdet := (h Torus inferInstance inferInstance inferInstance).2 hlt
  have := CompactAbelian.isDeterminedAbelianGroup_iff_topWeight_lt_aleph_one.1 hdet
  exact this.ne topWeight_eq_aleph_one

/-- TBE-OP-2831 (a compact Hausdorff abelian group is determined iff its weight is below
`non(N)`) holds under CH and fails under `MA(ℵ₁)`; both hypotheses are certified consistent with
ZFC as sentences faithful at the ambient universe. This is not a proof that the statement is
independent of ZFC, nor that Lean leaves it undecided. -/
def split :
    SplitByConsistentHypotheses ComfortDeterminedCompactAbelianIffWeightLtNonNull where
  pos := Cardinal.continuum.{0} = aleph 1
  neg := SetTheory.MartinsAxiomKappa (aleph 1)
  posConsistent := chIndependentOfZFC.toConsistentWithZFC
  negConsistent := martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC
  of_pos := of_ch
  not_of_neg := not_of_maAlephOne

end TopologyByExample.OpenProblems.Solutions.TbeOp2831
