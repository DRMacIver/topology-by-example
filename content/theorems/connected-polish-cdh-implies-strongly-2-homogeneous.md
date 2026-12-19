---
name: Connected Polish countable dense homogeneous spaces are strongly 2-homogeneous
kind: implication
hypotheses: [completely-metrizable, separable, connected, countable-dense-homogeneous]
conclusion: strongly-2-homogeneous
status: lean
lean: TopologyByExample.PolishSpaces.connected_polish_cdh_stronglyTwoHomogeneous
---
## Statement

In a [connected](../properties/connected.md)
[Polish](../properties/polish.md)
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space, a homeomorphism can carry any ordered pair of distinct points
to any other such pair. In particular the space is
[bihomogeneous](strongly-2-homogeneous-implies-bihomogeneous.md).

## Proof

If the space has a connected puncture, apply the
[ordered pair theorem](connected-separable-cdh-not-cut-point-space-implies-strongly-2-homogeneous.md).
The assertion is vacuous for the empty space.

Otherwise every point is a cut point. The
[open orbits](separable-cdh-implies-open-orbits.md) of the homeomorphism
group must [form just one orbit](open-orbits-connected-implies-homogeneous.md)
by connectedness. Thus the space is homogeneous, so the
[cut point characterisation](homogeneous-polish-cut-point-characterisation.md)
identifies it with the real line. An
[affine homeomorphism](../spaces/real-line/strongly-2-homogeneous.md) of
the line takes the first ordered pair to the second. $\blacksquare$
