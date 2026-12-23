---
name: Finitely generated fundamental group
aliases: [has finitely generated fundamental group]
role: secondary
lean: TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X
lean_invariant: TopologyByExample.Homeomorph.finitelyGeneratedFundamentalGroupSpace_iff
forms:
  noun: a finitely generated fundamental group
  predicate: has a finitely generated fundamental group
  negation: does not have a finitely generated fundamental group
  plural: have a finitely generated fundamental group
  plural_negation: do not have a finitely generated fundamental group
---
## Definition

A space $X$ **has a finitely generated fundamental group** if the fundamental
group $\pi_1(X, x)$ is finitely generated at every basepoint $x \in X$.

Every space with a [finite fundamental group](finite-fundamental-group.md) has
a finitely generated fundamental group.

## Motivation

A finitely generated fundamental group is a basic finiteness condition in algebraic topology, holding for all compact [manifolds](topological-manifold.md) and finite [CW complexes](cw-complex.md) while failing for wilder spaces such as the Hawaiian earring. It sits between having a [finite fundamental group](finite-fundamental-group.md) and arbitrary fundamental groups, and is preserved under homotopy equivalence and finite-sheeted covering maps. In geometric group theory, spaces with finitely generated fundamental groups provide the topological models for finitely generated groups.
