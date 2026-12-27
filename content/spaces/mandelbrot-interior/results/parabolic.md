---
name: 'Parabolic parameters on each component boundary'
status: lean
lean: TopologyByExample.MandelbrotInterior.dense_parabolic_frontier_component
order: 15
---
## Statement

For each component $V$ of $U$, the parameters at which some
periodic point has a root of unity as multiplier are dense in $\partial V$.

## Proof

Use the [multiplier coordinate](multipliers.md) on $\partial V$.
For a common positive return time, every point on the unit circle
is the derivative of the return map at a periodic point of the
corresponding quadratic. The roots of unity are dense on the circle,
and their images under the boundary homeomorphism are parabolic
parameters. Here a multiplier of a multiple return is a power of
the multiplier of the least return, so either test gives the same
root-of-unity condition. $\blacksquare$
