---
name: "σ-discrete"
role: secondary
counted: false
lean: TopologyByExample.SigmaDiscreteSpace X
lean_invariant: TopologyByExample.SigmaDiscreteSpace.invariant
forms:
  adjective: "σ-discrete"
  predicate: "is σ-discrete"
  negation: "is not σ-discrete"
  plural: "are σ-discrete"
  plural_negation: "are not σ-discrete"
---
## Definition

A space $X$ is **σ-discrete** if it is a countable union
$X=\bigcup_{n\in\mathbb N} D_n$ of [discrete](discrete.md) subspaces.
Thus for each $x\in D_n$ there is an open neighbourhood of $x$ meeting
$D_n$ only in $x$.

## Motivation

Every [countable space](../theorems/countable-implies-sigma-discrete.md)
is σ-discrete, since each singleton is discrete in its subspace topology.
The members $D_n$ can also be very large. Requiring the members to be
closed gives [σ-closed-discreteness](sigma-closed-discrete.md).
A σ-discrete space of [countable spread](../theorems/sigma-discrete-countable-spread-imply-countable.md)
is countable.

A [σ-compact](../theorems/sigma-compact-sigma-discrete-implies-functionally-countable.md)
σ-discrete space has only countable continuous real images.
