---
name: Large rigid dyadic continuum
aliases: []
construction: base
lean:
  type: TopologyByExample.RigidCubeQuotient.Continuum
  module: TopologyByExample.Spaces.RigidCubeQuotient.Properties
forms:
  subject: the large rigid dyadic continuum
---
## Definition

Fix an index set $A$ of cardinality greater than $2^{\mathfrak{c}}$ together with pairwise distinct cardinals $\kappa_a > 2^{\mathfrak{c}}$ for $a \in A$. Take the cube $[0, 1]^J$ over the coordinate set $J = (A \times \mathbb{N}) \sqcup \bigsqcup_{a \in A} B_a$, where $|B_a| = \kappa_a$. Choose a dense family of centres $c_a$ ($a \in A$), and let the cluster of $a$ consist of the points that agree with $c_a$ off $B_a$ and differ from $c_a$ in at most one coordinate. The clusters are closed, pairwise disjoint and of cardinality $\kappa_a$; the space is the quotient of the cube in which each cluster is collapsed to a point.

## Description

This [compact](compact.md) [Hausdorff](t2.md) continuum is a continuous image of a Cantor cube, hence [dyadic](dyadic.md). A self-homeomorphism must preserve the cardinalities of the fibres of the quotient map, which makes the space [rigid](rigid.md). It has cardinality greater than $2^{\mathfrak{c}}$, so its weight exceeds $\mathfrak{c}$.
