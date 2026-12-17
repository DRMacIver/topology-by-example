---
name: Every path in a Bernstein bouquet is constant
kind: transfer
operator: bernstein-bouquet
clauses: [[result.totally-path-disconnected]]
status: lean
lean: TopologyByExample.BernsteinBouquet.totallyPathDisconnected
---
## Statement

Every [Bernstein bouquet](../operators/bernstein-bouquet.md) is
[totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

Composing a path with any [coordinate evaluation](bernstein-bouquet-metrizable.md)
gives a path in $B$. [Every such path is constant](../spaces/bernstein-connected-set/totally-path-disconnected.md).
The original path is therefore constant in each coordinate and hence
constant. $\blacksquare$
