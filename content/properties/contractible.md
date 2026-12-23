---
name: Contractible
aliases: []
role: secondary
cross_ids:
  pi-base: P000199
lean: ContractibleSpace X
lean_invariant: TopologyByExample.Homeomorph.contractibleSpace_iff
forms:
  adjective: contractible
  predicate: is contractible
  negation: is not contractible
  plural: are contractible
  plural_negation: are not contractible
---
## Definition

A space $X$ is **contractible** if it is homotopy equivalent to a one-point
space; equivalently, the identity map $\mathrm{id}_X : X \to X$ is homotopic to
a constant map $X \to X$.

In particular, every contractible space is nonempty and
[path connected](path-connected.md), while the empty space is not contractible.

## Motivation

Contractibility is the strongest form of homotopic triviality: a contractible space has trivial homotopy and reduced homology groups in all dimensions, and in particular is [simply connected](simply-connected.md). Convex subsets of Euclidean spaces, such as the [unit interval](../spaces/unit-interval/index.md), are contractible, and contractible spaces serve as the local building blocks in algebraic topology and covering space theory.
