---
name: The countable chain condition on binary layers
kind: general
concerns: {properties: [countable-chain-condition]}
status: lean
lean: TopologyByExample.PrefixLayers.Diagram.ccc
---
## Statement

The [binary layer construction](binary-layers-compact.md)
preserves the [countable chain condition](../properties/countable-chain-condition.md):
if $K$ satisfies it, so does the resulting space. Compactness of $K$
is unnecessary.

## Proof

Every nonempty open set meets a layer, since every region $V_i$ is
nonempty. In a pairwise disjoint family of such sets, at most
countably many meet a fixed layer. Their nonempty traces are distinct
and pairwise disjoint. There are countably many layers. $\blacksquare$
