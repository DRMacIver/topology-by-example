---
name: 'Has a σ-discrete base'
role: secondary
counted: false
lean: TopologyByExample.SigmaDiscreteBase X
lean_invariant: TopologyByExample.SigmaDiscreteBase.invariant
forms:
  noun: 'σ-discrete base'
  predicate: 'has a σ-discrete base'
  negation: 'has no σ-discrete base'
  plural: 'have a σ-discrete base'
  plural_negation: 'have no σ-discrete base'
---
## Definition

A space $X$ has a **σ-discrete base** if it has a base
$\mathcal B=\bigcup_{n\in\mathbb N}\mathcal B_n$ in which each
$\mathcal B_n$ is a discrete family in $X$. For each $x\in X$
and $n\in\mathbb N$ there must be a neighbourhood of $x$ meeting
at most one member of $\mathcal B_n$.

## Motivation

A [development together with collectionwise normality](../theorems/collectionwise-normal-developable-imply-sigma-discrete-base.md)
supplies a base of this kind. In particular every
[pseudometrizable space](../theorems/pseudometrizable-implies-sigma-discrete-base.md)
has one. Discreteness of each family gives both
[disjointness](../theorems/sigma-discrete-base-implies-sigma-disjoint-base.md)
and [local finiteness](../theorems/sigma-discrete-base-implies-sigma-locally-finite-base.md).
The neighbourhood condition applies even to points outside the union
of the family.
