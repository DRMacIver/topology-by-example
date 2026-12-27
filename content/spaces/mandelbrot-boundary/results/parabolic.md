---
name: 'Density of parabolic parameters'
status: lean
lean: TopologyByExample.closure_quadraticParabolicSet
order: 41
---
## Statement

The set of parabolic parameters, where some periodic point has a
root of unity as multiplier, has closure exactly $B$.

## Proof

A [parabolic point belongs to the Julia set](../../../families/quadratic-julia-sets/results/parabolic.md).
Off $B$ there is an iterate expanding on the Julia set by the
[critical orbit criterion](critical-closure.md). At a periodic point
in $J_c$ this implies repulsion, by taking a common multiple of its period
and the expanding return time. So every parabolic parameter lies in $B$.

Conversely each open disc meeting $B$ meets the interior of $M$
by [density of the interior](../../mandelbrot-set/results/closed-interior.md).
It also meets the complement of $M$. Being connected it meets the
boundary of the component containing the chosen interior point.
[Parabolic parameters are dense there](../../mandelbrot-interior/results/parabolic.md). $\blacksquare$
