---
name: 'Connected Julia sets failing local connectedness'
status: lean
lean: TopologyByExample.closure_connected_not_locallyConnected_juliaSet
order: 24
---
## Statement

The closure of the set of parameters for which the
[Julia set](../../../families/quadratic-julia-sets/index.md) is connected
and fails to be locally connected is $B$.

## Proof

Connectedness puts the parameter [in $M$](../../../families/quadratic-julia-sets/results/connectedness.md).
An [interior parameter](../../mandelbrot-interior/results/attraction.md)
has an attracting cycle and therefore a
[locally connected Julia set](../../../families/quadratic-julia-sets/results/attracting-landing.md).
This leaves only the boundary. Conversely, the
[Cremer parameters](cremer.md) lie densely in $B$ and each gives a connected
Julia set that [fails to be locally connected](../../../families/quadratic-julia-sets/values/cremer.md). $\blacksquare$
