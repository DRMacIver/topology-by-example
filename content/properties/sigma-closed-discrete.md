---
name: "σ-closed-discrete"
aliases: ["strongly σ-discrete"]
role: secondary
counted: false
lean: TopologyByExample.SigmaClosedDiscreteSpace X
lean_invariant: TopologyByExample.SigmaClosedDiscreteSpace.invariant
forms:
  adjective: "σ-closed-discrete"
  predicate: "is σ-closed-discrete"
  negation: "is not σ-closed-discrete"
  plural: "are σ-closed-discrete"
  plural_negation: "are not σ-closed-discrete"
---
## Definition

A space $X$ is **σ-closed-discrete** if it is a countable union
$X=\bigcup_{n\in\mathbb N} D_n$ of closed [discrete](discrete.md) subspaces.

## Motivation

Each subset of $D_n$ is closed in $X$. As a result every subset
of $X$ is [both $F_\sigma$ and $G_\delta$](../theorems/sigma-closed-discrete-all-subsets-gdelta.md).
In a [$T_1$ space](t1.md) in which every closed set is $G_\delta$,
[σ-discreteness already suffices](../theorems/sigma-discrete-t1-gdelta-space-imply-sigma-closed-discrete.md).
For instance every [countable $T_1$ space](../theorems/countable-t1-imply-sigma-closed-discrete.md)
is σ-closed-discrete.
