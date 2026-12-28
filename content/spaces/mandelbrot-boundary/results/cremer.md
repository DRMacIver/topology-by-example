---
name: 'The boundary as a closure of Cremer parameters'
status: lean
lean: TopologyByExample.closure_quadraticCremerSet
order: 23
---
## Statement

Let $C$ be the set of parameters for which $f_c$ has a
[Cremer cycle](../../../families/quadratic-julia-sets/index.md).
Then $\overline C=B$.

## Proof

Off $B$ the [closed critical orbit](critical-closure.md) misses the Julia set
$J_c$. The expansion criterion gives an iterate with derivative of modulus
greater than one on $J_c$. At a periodic Julia point use a common multiple of
its period and the expanding return time. The chain rule forces the multiplier
of the cycle to have modulus greater than one. Thus $C\subseteq B$.

Every disc about a point of $B$ meets the interior of $M$ since
[$M$ is the closure of its interior](../../mandelbrot-set/results/closed-interior.md).
The disc also meets the exterior, so it meets the boundary of some interior
component $V$. Cremer parameters are
[residual on $\partial V$](../../mandelbrot-interior/results/cremer.md), hence
dense there by the Baire category theorem. Thus the disc meets $C$. $\blacksquare$
