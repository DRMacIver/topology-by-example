---
name: Locally orderable
role: secondary
cross_ids:
  pi-base: P000120
lean: TopologyByExample.LocallyOrderableSpace X
lean_invariant: TopologyByExample.Homeomorph.locallyOrderableSpace_iff
forms:
  adjective: locally orderable
  predicate: is locally orderable
  negation: is not locally orderable
  plural: are locally orderable
  plural_negation: are not locally orderable
---
## Definition

A space is **locally orderable** if every point has a [linearly orderable](linearly-orderable.md) neighbourhood in the subspace topology.

## Motivation

Local orderability relaxes [linear orderability](linearly-orderable.md) to a local condition, allowing spaces that are orderable around every point even when no single global linear order induces the topology. A basic example is the circle, which is [locally $1$-Euclidean](locally-one-euclidean.md) and hence locally orderable, yet cannot be linearly ordered globally. Locally orderable spaces inherit local properties of ordered spaces, such as [local Hausdorffness](locally-hausdorff.md), without needing global separation or connectedness constraints.
