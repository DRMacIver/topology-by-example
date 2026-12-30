---
name: Clopen bases on binary layers
kind: general
concerns: {properties: [zero-dimensional]}
status: lean
lean: TopologyByExample.PrefixLayers.Diagram.zero
---
## Statement

In the [binary layer construction](binary-layers-compact.md), if
$K$ is [zero-dimensional](../properties/zero-dimensional.md), so is the resulting space. Compactness
of $K$ is unnecessary here.

## Proof

Each layer is closed since every tip has a neighbourhood using only
longer words. Its clopen sets therefore remain clopen. The basic set
$W(i,m)$ meets each layer in a clopen set, and every other tip $p_j$
has a tail missing it by eventual disagreement. Hence $W(i,m)$ is
itself clopen. $\blacksquare$
