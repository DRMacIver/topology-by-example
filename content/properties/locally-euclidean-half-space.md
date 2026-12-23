---
name: Locally a Euclidean half-space
role: secondary
counted: false
cross_ids:
  pi-base: P000235
lean: TopologyByExample.LocalModels.Variable true X
lean_invariant: TopologyByExample.LocalModels.variable_iff
forms:
  adjective: locally a Euclidean half-space
  predicate: is locally a Euclidean half-space
  negation: is not locally a Euclidean half-space
  plural: are locally a Euclidean half-space
  plural_negation: are not locally a Euclidean half-space
---
## Definition

For $n\ge 1$ put $H^n=\mathbb R^{n-1}\times[0,\infty)$ with its subspace
topology, and let $H^0$ be a one-point space.

A space is **locally a Euclidean half-space** if each point has an open
neighbourhood homeomorphic to an open subset of $H^n$ for some
integer $n\ge 0$. The dimension may depend on the point.

## Motivation

This condition describes [locally Euclidean](../theorems/locally-euclidean-implies-locally-euclidean-half-space.md) spaces with a boundary allowed: a point may also have a neighbourhood like a closed half-space. The dimension may vary from point to point. The local consequences are the same as for locally Euclidean spaces, namely [local metrizability](../theorems/locally-euclidean-half-space-implies-locally-metrizable.md), [local compactness](../theorems/locally-euclidean-half-space-implies-locally-compact.md) and [local contractibility](../theorems/locally-euclidean-half-space-implies-locally-contractible.md). The [unit interval](../spaces/unit-interval/index.md) satisfies this condition but is not locally Euclidean.
