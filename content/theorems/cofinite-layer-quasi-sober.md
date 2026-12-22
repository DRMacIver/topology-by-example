---
name: 'No cofinite layer extension is quasi-sober'
kind: transfer
operator: cofinite-layer
clauses:
  - [~result.quasi-sober]
status: lean
lean: TopologyByExample.CofiniteLayer.not_quasiSober
---
## Statement

No [cofinite layer extension](../operators/cofinite-layer.md) is
[quasi-sober](../properties/quasi-sober.md).

## Proof

The whole space is nonempty, closed and
[irreducible](cofinite-layer-hyperconnected.md). No original point
has dense singleton, since the added layer is open and misses it.
Each new singleton is closed and proper. The whole space therefore
has [no generic point](quasi-sober-hyperconnected-implies-has-generic-point.md). $\blacksquare$
