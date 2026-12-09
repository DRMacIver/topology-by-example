/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.NotDeterminedBasic
public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.NotDeterminedTransfer
public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.WeightBridge

/-!
# A determined compact abelian group is metrizable

This file proves that a compact abelian group which is determined (restriction of characters
to any dense subgroup is a homeomorphism of character groups) is second countable, hence of
weight below `ℵ₁` (`secondCountable_of_isDetermined`, `topWeight_lt_aleph_one_of_isDetermined`).
Two inputs are taken as hypotheses, as they are proved separately:

* `CompactAbelianCharsSeparate`: continuous characters separate the points of compact
  Hausdorff abelian groups;
* `SeparableQuotientStatement`: a compact Hausdorff abelian group with uncountably many
  continuous characters has a compact Hausdorff quotient that still has uncountably many
  continuous characters and contains a countable dense subgroup.

The argument: if `G` is not second countable, it has uncountably many continuous characters
(characters separate points). Take a quotient `f : G → K` as above, with a countable dense
subgroup `D`. Since `G` is determined, some compact `X ⊆ D` and some neighbourhood `U` of `1`
in the circle are such that only the trivial character of `K` maps `X` into `U`. But `X` is
countable, so `K` has only countably many continuous characters, a contradiction.

This follows D. Dikranjan and D. Shakhmatov, *Quasi-convex density and determining subgroups
of compact abelian groups*, J. Math. Anal. Appl. 363 (2010), arXiv:0807.3846, Theorem 2.2 and
Corollaries 2.4–2.6. (As recalled there, Comfort, Raczkowski and Trigos-Arrieta proved that
determined compact abelian groups are metrizable under the Continuum Hypothesis, and Hernández,
Macario and Trigos-Arrieta removed that assumption; Corollary 2.6 of Dikranjan and Shakhmatov
gives another proof.) Departures: only the
countable case of their Theorem 2.2 is used; determinedness is not passed to the quotient
(their Fact 1.8) but transferred through the dense preimage of `D`; and the reduction to a
quotient with a countable dense subgroup, which they obtain from the structure theory of compact
abelian groups, is proved by an elementary argument elsewhere (`exists_separableQuotient`) and
taken here as a hypothesis.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set TopologicalSpace TopologyByExample.OpenProblems

/-- Every compact Hausdorff abelian group with uncountably many continuous characters maps
continuously onto a compact Hausdorff abelian group that has a countable dense subgroup and
still has uncountably many continuous characters. -/
def SeparableQuotientStatement : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G], IsTopologicalGroup G → CompactSpace G →
    T2Space G → ¬ Countable (ContinuousMonoidHom G Circle) →
    ∃ (K : Type) (_ : CommGroup K) (_ : TopologicalSpace K), IsTopologicalGroup K ∧
      CompactSpace K ∧ T2Space K ∧ ∃ f : ContinuousMonoidHom G K, Function.Surjective f ∧
        (∃ D : Subgroup K, (D : Set K).Countable ∧ Dense (D : Set K)) ∧
        ¬ Countable (ContinuousMonoidHom K Circle)

/-- A determined compact abelian group is second countable, given that continuous characters
separate points of compact abelian groups and that compact abelian groups with uncountably many
characters have quotients with a countable dense subgroup and uncountably many characters. -/
theorem secondCountable_of_isDetermined (hsep : CompactAbelianCharsSeparate)
    (hquot : SeparableQuotientStatement) {G : Type} [CommGroup G] [TopologicalSpace G]
    [CompactSpace G] (hG : Opit2Ch38To55.IsDeterminedAbelianGroup G) :
    SecondCountableTopology G := by
  have hTG := hG.1
  have hT2 := hG.2.1
  by_contra hnot
  have hunc := not_countable_continuousMonoidHom_of_not_secondCountable hsep hnot
  obtain ⟨K, _, _, -, -, _, f, hf, ⟨D, hDc, hDd⟩, hK⟩ :=
    hquot G hTG inferInstance hT2 hunc
  obtain ⟨X, hXD, hXc, U, hU, h1, hX⟩ := exists_isCompact_forall_mapsTo_eq_one hG f hf D hDd
  exact hK (countable_continuousMonoidHom_of_isCompact hXc (hDc.mono hXD) hU h1 hX)

/-- A determined compact abelian group has weight below `ℵ₁`, under the same hypotheses as
`secondCountable_of_isDetermined`. -/
theorem topWeight_lt_aleph_one_of_isDetermined (hsep : CompactAbelianCharsSeparate)
    (hquot : SeparableQuotientStatement) {G : Type} [CommGroup G] [TopologicalSpace G]
    [CompactSpace G] (hG : Opit2Ch38To55.IsDeterminedAbelianGroup G) :
    topWeight G < (Cardinal.aleph 1 : Cardinal.{0}) :=
  topWeight_lt_aleph_one_iff.2 (secondCountable_of_isDetermined hsep hquot hG)

end TopologyByExample.OpenProblems.Solutions.CompactAbelian
