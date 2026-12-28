---
name: Size after adding a countable cofinite layer
kind: transfer
operator: countable-cofinite-layer
clauses:
  - [~result.countable, arg1.countable]
  - [~arg1.countable, result.countable]
  - [~result.cardinality-aleph-one, arg1.cardinality-aleph-one]
  - [~arg1.cardinality-aleph-one, result.cardinality-aleph-one]
  - [~result.cardinality-c, arg1.cardinality-c]
  - [~arg1.cardinality-c, result.cardinality-c]
  - [~result.cardinality-2-to-c, arg1.cardinality-2-to-c]
  - [~arg1.cardinality-2-to-c, result.cardinality-2-to-c]
status: lean
lean: TopologyByExample.CofiniteLayer.countable_iff
lean_proof: >-
  ⟨TopologyByExample.CofiniteLayer.countable_iff.mp,
   TopologyByExample.CofiniteLayer.countable_iff.mpr,
   TopologyByExample.CofiniteLayer.alephOne_iff.mp,
   TopologyByExample.CofiniteLayer.alephOne_iff.mpr,
   TopologyByExample.CofiniteLayer.continuum_iff.mp,
   TopologyByExample.CofiniteLayer.continuum_iff.mpr,
   TopologyByExample.CofiniteLayer.powerContinuum_iff.mp,
   TopologyByExample.CofiniteLayer.powerContinuum_iff.mpr⟩
---
## Statement

The [countable cofinite layer extension](../operators/countable-cofinite-layer.md)
preserves and reflects [countability](../properties/countable.md) and
each of the cardinalities [$\aleph_1$](../properties/cardinality-aleph-one.md),
[$\mathfrak c$](../properties/cardinality-c.md) and
[$2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

The extension has cardinality $|X|+\aleph_0=\max(|X|,\aleph_0)$.
It is countable exactly when $X$ is countable, and otherwise has
the same cardinality as $X$. $\blacksquare$
