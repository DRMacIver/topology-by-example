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

A contractible space can be shrunk to a point within itself, so it is indistinguishable from a point up to homotopy. Every contractible space is [path connected](../theorems/contractible-implies-path-connected.md), [simply connected](../theorems/contractible-implies-simply-connected.md), [acyclic](../theorems/contractible-implies-acyclic.md) and [weakly contractible](../theorems/contractible-implies-weakly-contractible.md). Nonempty convex subsets of Euclidean space such as the [unit interval](../spaces/unit-interval/index.md) are contractible. The [long line](../spaces/long-line/index.md) is weakly contractible but not contractible, while for [CW-complexes](cw-complex.md) the two properties [agree](../theorems/cw-complex-weakly-contractible-implies-contractible.md).
