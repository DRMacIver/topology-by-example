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

A group with finitely many generators can often be handled by finite means, so this is a natural finiteness condition on a space. It holds in every [compact CW-complex](../theorems/cw-compact-implies-finitely-generated-pi1.md) and in every space with [finite fundamental groups](../theorems/finite-fundamental-group-implies-finitely-generated-fundamental-group.md). The [circle](../spaces/circle/index.md) has the property with an infinite group. The [Hawaiian earring](../spaces/hawaiian-earring/index.md) fails it, although it is compact and metrizable.
