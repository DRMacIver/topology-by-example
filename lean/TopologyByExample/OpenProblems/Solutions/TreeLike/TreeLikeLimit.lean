/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.InverseLimit

/-!
# Inverse limits with tree-cover refinements are tree-like

For an inverse sequence of nonempty compact metrizable spaces with surjective bonding maps, each of
which has tree covers refining its finite open covers, the limit is compact, metrizable and
Hausdorff, and every finite open cover of it has a refinement whose nerve is a tree, in the explicit
form `HasTreeRefinements`. If moreover the coordinate spaces are connected, so is the limit; and a
nontrivial such limit is a tree-like continuum (`treeLike_limit`, whose conclusion is, clause for
clause, the definition of a tree-like metric continuum by tree-shaped refinements of finite open
covers). Together with `hasTreeCovers_realization`, this applies to inverse limits of geometric
realizations of finite trees with surjective bonding maps.

This is general machinery about inverse limits of tree-like continua. It is motivated by Minc's
inverse-limit constructions of tree-like continua admitting self-maps and homeomorphisms without
periodic points; those constructions are not formalized here.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable (f : ∀ n, C(X (n + 1), X n))

/-- The limit of an inverse sequence of nonempty compact Hausdorff spaces with surjective bonding
maps, each having tree covers refining its finite open covers, has tree refinements. -/
theorem hasTreeRefinements_limit [∀ n, T2Space (X n)] [∀ n, CompactSpace (X n)]
    [∀ n, Nonempty (X n)] (hsurj : ∀ n, Function.Surjective (f n))
    (h : ∀ n, HasTreeCovers (X n)) : HasTreeRefinements (Limit f) :=
  hasTreeRefinements_of_treeCovers (hasTreeCovers_limit f hsurj h)

/-- The full list of properties of a tree-like continuum for such a limit: nontrivial, compact,
connected, Hausdorff, metrizable, with tree refinements of its finite open covers. The conjuncts
are grouped as in the definition of a tree-like metric continuum (a metrizable continuum, together
with tree refinements), so the conclusion is definitionally that predicate. -/
theorem treeLike_limit [∀ n, T2Space (X n)] [∀ n, CompactSpace (X n)] [∀ n, Nonempty (X n)]
    [∀ n, ConnectedSpace (X n)] [∀ n, MetrizableSpace (X n)]
    (hsurj : ∀ n, Function.Surjective (f n)) (h : ∀ n, HasTreeCovers (X n))
    (hnt : Nontrivial (Limit f)) :
    ((Nontrivial (Limit f) ∧ CompactSpace (Limit f) ∧ ConnectedSpace (Limit f) ∧
      T2Space (Limit f)) ∧ MetrizableSpace (Limit f)) ∧ HasTreeRefinements (Limit f) :=
  ⟨⟨⟨hnt, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩,
    hasTreeRefinements_limit f hsurj h⟩

end TopologyByExample.TreeLike
