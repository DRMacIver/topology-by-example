---
name: Large rigid dyadic continuum
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.RigidCubeQuotient.Continuum.nonempty}
lean:
  type: TopologyByExample.RigidCubeQuotient.Continuum
  module: TopologyByExample.Spaces.RigidCubeQuotient.Properties
forms:
  subject: the large rigid dyadic continuum
---
## Definition

Fix an index set $A$ together with pairwise distinct cardinals $\kappa_a$ for $a \in A$ with $2^{\mathfrak{c}} < \kappa_a < |A|$; for instance, $|A|$ can be a cardinal $\lambda$ with $\lambda = \aleph_\lambda$ above $2^{\mathfrak{c}}$, which has $\lambda$ smaller alephs above $2^{\mathfrak{c}}$. Take the cube $[0, 1]^J$ over the coordinate set $J = (A \times \mathbb{N}) \sqcup \bigsqcup_{a \in A} B_a$, where $|B_a| = \kappa_a$. Choose points $c_a \in [0,1]^J$ ($a \in A$), the *centres*, forming a dense set, such that for $a \ne b$ the points $c_a$ and $c_b$ differ at infinitely many coordinates of $\{a\} \times \mathbb{N}$. For instance, since $|J| = |A|$, enumerate by $A$ the finite partial assignments of rational values to coordinates, and let $c_a$ extend the assignment of $a$ by the value $1$ on $\{a\} \times \mathbb{N}$ and $0$ elsewhere. Let the cluster of $a$ consist of the points that agree with $c_a$ off $B_a$ and differ from $c_a$ in at most one coordinate. The clusters are closed, pairwise disjoint and of cardinality $\kappa_a$; the space is the quotient of the cube in which each cluster is collapsed to a point.

## Description

This [compact](compact.md) [Hausdorff](t2.md) continuum is a continuous image of a Cantor cube, hence [dyadic](dyadic.md). A self-homeomorphism must preserve the cardinalities of the fibres of the quotient map, which makes the space [rigid](rigid.md). It has cardinality greater than $2^{\mathfrak{c}}$, so its weight exceeds $\mathfrak{c}$.
