---
value: true
status: lean
lean: TopologyByExample.RadialLayers.countableDimensional
---
## Proof

Fix $i$ and $d$. To isolate one point of this layer, take that point,
all of $Y$, all triples with first index different from $i$, and
all triples of depth greater than $d$. This set satisfies the
[three conditions for openness](index.md). In the first condition
only the index $i$ can be missing, and in the third condition the
next depth is always included. Thus each layer is discrete.

These countably many layers together with the
[embedded copy](contains-beta-nat.md) of $Y$ cover $X$.
Each is zero-dimensional, and $Y$ has a
[base of clopen sets](../stone-cech-naturals/index.md).
$\blacksquare$
