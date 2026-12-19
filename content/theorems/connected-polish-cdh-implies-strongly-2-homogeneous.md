---
name: Connected Polish countable dense homogeneous spaces are strongly 2-homogeneous
kind: implication
hypotheses: [completely-metrizable, separable, connected, countable-dense-homogeneous]
conclusion: strongly-2-homogeneous
status: lean
lean: TopologyByExample.PolishSpaces.connected_polish_cdh_stronglyTwoHomogeneous
---
## Statement

Every [connected](../properties/connected.md)
[Polish](../properties/polish.md)
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space is [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md).

## Proof

If the space has a cut point, it is
[homeomorphic to the real line](polish-cdh-cut-point-characterisation.md).
On the line, an [affine homeomorphism](../spaces/real-line/strongly-2-homogeneous.md)
carries any ordered pair of distinct points to any other.

Otherwise the [ordered pair theorem](connected-separable-cdh-not-cut-point-space-implies-strongly-2-homogeneous.md)
applies. After moving the first point to its destination, we can move the
second while fixing the first because the punctured space is connected.
$\blacksquare$
