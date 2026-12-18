---
name: Connectedness of a Bernstein bouquet
kind: transfer
operator: bernstein-bouquet
conditions: [arg1.nonempty]
clauses: [[result.connected]]
status: lean
lean: TopologyByExample.BernsteinBouquet.connected
---
## Statement

A [Bernstein bouquet](../operators/bernstein-bouquet.md) on a nonempty
index set is [connected](../properties/connected.md).

## Proof

Each branch is an [isometric copy](bernstein-bouquet-metrizable.md) of
[Bernstein's connected set](../spaces/bernstein-connected-set/connected.md).
These connected subsets cover the bouquet and contain a common point.
$\blacksquare$
