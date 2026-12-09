/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.PeterWeyl
public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.SeparableQuotient
public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.NotDetermined
public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.MetrizableDetermined

/-!
# A compact abelian group is determined if and only if it has countable weight

A compact Hausdorff abelian topological group `G` is *determined* (every dense subgroup `D`
induces, by restriction, a topological isomorphism between the character groups of `G` and of
`D`) exactly when its weight is countable, that is, when `G` is metrizable.

* Countable weight gives determinedness: `isDeterminedAbelianGroup_of_secondCountable`.
* Conversely, a determined compact abelian group of uncountable weight would have uncountably
  many continuous characters (they separate points, by the abelian case of the Peter–Weyl
  theorem `compactAbelianCharsSeparate`), hence a quotient with a countable dense subgroup and
  uncountably many characters (`exists_separableQuotient`); a determining countable subgroup of
  that quotient would force it to have only countably many characters
  (`secondCountable_of_isDetermined`).

The converse direction is due to S. Hernández, S. Macario and F. J. Trigos-Arrieta (J. Math.
Anal. Appl. 2008), after W. W. Comfort, S. U. Raczkowski and F. J. Trigos-Arrieta proved it under
the continuum hypothesis; the proof here follows the short proof of D. Dikranjan and
D. Shakhmatov (arXiv:0807.3846, Corollary 2.6), with their use of the structure theory of compact
abelian groups replaced by an elementary argument of this project's own. The direct direction is
due to M. J. Chasco and to L. Außenhofer; the proof here is a direct argument for the compact
case written for this project, not taken from their papers. Of these sources only the paper of
Dikranjan and Shakhmatov was read; the papers of Hernández, Macario and Trigos-Arrieta, of
Chasco and of Außenhofer were not. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open TopologyByExample.OpenProblems

/-- The hypothesis form of `exists_separableQuotient`, discharged by it. -/
theorem separableQuotientStatement : SeparableQuotientStatement :=
  fun _ _ _ _ h2 _ hG => by
    have := h2
    exact exists_separableQuotient compactAbelianCharsSeparate hG

/-- **A compact Hausdorff abelian group is determined iff its weight is countable.** -/
theorem isDeterminedAbelianGroup_iff_topWeight_lt_aleph_one {G : Type} [CommGroup G]
    [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G] [CompactSpace G] :
    Opit2Ch38To55.IsDeterminedAbelianGroup G ↔
      topWeight G < (Cardinal.aleph 1 : Cardinal.{0}) := by
  constructor
  · exact topWeight_lt_aleph_one_of_isDetermined compactAbelianCharsSeparate
      separableQuotientStatement
  · intro h
    have : SecondCountableTopology G := topWeight_lt_aleph_one_iff.mp h
    exact isDeterminedAbelianGroup_of_secondCountable

end TopologyByExample.OpenProblems.Solutions.CompactAbelian
