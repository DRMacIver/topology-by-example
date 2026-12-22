---
name: "Circle-free neighbourhoods give semilocal simple connectivity"
kind: general
concerns: {properties: [t2, semilocally-simply-connected], spaces: [circle]}
status: lean
lean: TopologyByExample.LocalHomotopy.semiSimple_of_local_no_circle
---
## Statement

If each point of a Hausdorff space has a neighbourhood containing no
embedded circle, then the space is
[semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

The image of any loop in such a neighbourhood is path connected
and contains no circle. It is [weakly contractible](no-circle-weak-contraction.md)
and therefore [simply connected](weakly-contractible-implies-simply-connected.md).
The loop contracts in its image relative to the basepoint. $\blacksquare$
