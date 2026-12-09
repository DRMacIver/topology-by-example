/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.OpenProblems.Solutions.TbeOp4756.JonesA
public import TopologyByExample.OpenProblems.Solutions.TbeOp4756.PsiPropertyA

/-!
# TBE-OP-4756: separable `(a)`-spaces with an uncountable closed discrete subset

TBE-OP-4756 (Bonanzinga and Matveev, in *Open Problems in Topology II*, Ch. 2, Question 9) asks
whether there is a separable Tychonoff space with Matveev's property `(a)` containing an
uncountable closed discrete subset. This file packages a `SplitByConsistentHypotheses`
certificate with positive hypothesis Martin's axiom for `ℵ₁` and negative hypothesis the
continuum hypothesis.

* Under `MA(ℵ₁)`, the Ψ-space of an almost disjoint family of size `ℵ₁` is such a space
  (`of_maAlephOne`): it is Hausdorff, zero-dimensional and separable, its added points form an
  uncountable closed discrete set, and it has property `(a)` (`hasPropertyA_psiSpace`).
* Under CH there is no such space (`not_of_ch`): in a separable space with property `(a)` every
  closed discrete set has cardinality below `𝔠 = ℵ₁` (`mk_lt_continuum_of_hasPropertyA`), so it is
  countable.
* Both hypotheses are certified consistent with ZFC, as set-theoretic sentences faithful to the
  Lean propositions when read in the ambient universe `ZFSet.{0}` (`split`).

What the certificate licenses is exactly this: the statement holds under `MA(ℵ₁)` and fails under
CH, and each of the two hypotheses is certified consistent with ZFC. It is **not** a proof that
any set-theoretic sentence expressing the statement is independent of ZFC: the two implications
are theorems of Lean's type theory about Lean's one universe, not derivations in ZFC. Nor does it
show that Lean leaves the statement undecided, since a sentence true in a countable transitive
model can fail in `ZFSet.{0}`.

The question as posed in the source asks more: whether it is consistent with `2^ℵ₀ < 2^ℵ₁` that
a separable `(a)`-space contains an uncountable closed discrete subspace. The catalogue
statement `BonanzingaMatveevSeparablePropertyAUncountableClosedDiscrete` has since been updated
to include that hypothesis; the certificate here (`split`) applies only to the unconstrained
existence statement `UnconstrainedStatement` below and says nothing about the question under
`2^ℵ₀ < 2^ℵ₁` (which fails under `MA(ℵ₁)`).

The two sides follow S. Gomes da Silva, *Closed discrete subsets of separable spaces and
relative versions of normality, countable paracompactness and property (a)*, Comment. Math.
Univ. Carolin. 52 (2011), no. 3, 435–444, which records this undecidability for the relative
version of property `(a)`. The CH side is the proof of its Theorem 4.1, specialised to spaces
with property `(a)`. The `MA(ℵ₁)` side takes the route of its Proposition 1.5, a Ψ-space
`Ψ(𝒜)` with `|𝒜| = ℵ₁`; the paper quotes property `(a)` for `Ψ(𝒜)` with `|𝒜| < 𝔭` from the
literature without proof (its Proposition 1.3), and the direct `σ`-centred forcing argument
from `MA(ℵ₁)` given here is the agents' own. The Ψ-space, its separation properties and the
continuum-sized almost disjoint family are existing library material. The agents' arguments
have not been checked by a human. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4756

open TopologyByExample.Forcing TopologyByExample.OpenProblems.GeneralAndOrdered Cardinal
open scoped Cardinal

/-- The unconstrained version of TBE-OP-4756 (dropping the `2^{ℵ₀} < 2^{ℵ₁}` hypothesis of
Bonanzinga–Matveev Question 9): existence of a separable Tychonoff `(a)`-space containing an
uncountable closed discrete subset. -/
abbrev UnconstrainedStatement : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ TopologicalSpace.SeparableSpace X ∧ HasPropertyA X ∧
    ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ ¬ D.Countable

/-- The unconstrained version of TBE-OP-4756 holds under `MA(ℵ₁)`: the Ψ-space of an almost
disjoint family of size `ℵ₁` is a separable Tychonoff space with property `(a)` whose added points
form an uncountable closed discrete set. -/
theorem of_maAlephOne (hMA : SetTheory.MartinsAxiomKappa (aleph 1)) :
    UnconstrainedStatement := by
  obtain ⟨𝒜, h𝒜, hcard⟩ := exists_almostDisjointFamily_mk_eq_aleph_one
  have := PsiSpace.t2Space h𝒜.finite_inter
  have := PsiSpace.zeroDimensionalSpace h𝒜.finite_inter
  refine ⟨PsiSpace 𝒜, inferInstance, inferInstance, PsiSpace.separableSpace h𝒜.infinite_members,
    hasPropertyA_psiSpace hMA h𝒜 hcard.le, PsiSpace.addedPoints, PsiSpace.isClosed_addedPoints,
    isDiscrete_iff_discreteTopology.2 inferInstance, fun hc ↦ ?_⟩
  have hmk : #(PsiSpace.addedPoints (𝒜 := 𝒜)) = #𝒜 :=
    mk_range_eq _ fun _ _ h ↦ PsiSpace.point.inj h
  have hle := Cardinal.mk_le_aleph0_iff.2 hc.to_subtype
  rw [hmk, hcard] at hle
  exact (aleph0_lt_aleph_one.trans_le hle).false

/-- The unconstrained version of TBE-OP-4756 fails under the continuum hypothesis: in a separable
space with property `(a)`, every closed discrete set has cardinality below `𝔠 = ℵ₁`, so it is
countable. -/
theorem not_of_ch (hCH : Cardinal.continuum.{0} = aleph 1) :
    ¬ UnconstrainedStatement := by
  rintro ⟨X, _, -, _, ha, D, hDc, hDd, hDu⟩
  have hlt := mk_lt_continuum_of_hasPropertyA ha hDc hDd
  rw [hCH, ← succ_aleph0, Order.lt_succ_iff] at hlt
  exact hDu (Set.countable_coe_iff.1 (Cardinal.mk_le_aleph0_iff.1 hlt))

/-- The unconstrained version of TBE-OP-4756 (a separable Tychonoff space with property `(a)` and
an uncountable closed discrete subset, without `2^{ℵ₀} < 2^{ℵ₁}`) holds under `MA(ℵ₁)` and fails
under CH; both hypotheses are certified consistent with ZFC as sentences faithful at the ambient
universe. This is not a proof that the statement is independent of ZFC, nor that Lean leaves it
undecided. -/
def split :
    SplitByConsistentHypotheses UnconstrainedStatement where
  pos := SetTheory.MartinsAxiomKappa (aleph 1)
  neg := Cardinal.continuum.{0} = aleph 1
  posConsistent := martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC
  negConsistent := chIndependentOfZFC.toConsistentWithZFC
  of_pos := of_maAlephOne
  not_of_neg := not_of_ch

end TopologyByExample.OpenProblems.Solutions.TbeOp4756
