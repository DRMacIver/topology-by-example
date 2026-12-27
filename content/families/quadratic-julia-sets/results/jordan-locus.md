---
name: 'The complete Jordan curve locus'
status: lean
lean: TopologyByExample.isJordanCurve_juliaSet_iff_cardioid_or_cusp
order: 47
---
## Statement

The Julia set $J_c$ is a Jordan curve exactly when
$$
 c\in\{\lambda/2-\lambda^2/4:|\lambda|<1\}\ \cup\ \{1/4\}.
$$

## Proof

*The cardioid and the cusp give Jordan curves.* On the
[open main cardioid](../../../spaces/mandelbrot-interior/results/cardioid.md)
this follows from the [attracting case](attracting.md).
At $1/4$ use the [quarter-disc theorem](quarter-disc.md).

*A Jordan curve forces one of these parameters.* The
[external angle coordinate](ray-homeomorphism.md) gives just one fixed
point on $J_c$, since $w^2=w$ has just one solution on the unit circle.
The roots of $z^2-z+c=0$ lie in $K_c$. They are distinct unless $c=1/4$.
Thus away from $1/4$ a fixed point lies in $\operatorname{int}K_c$.

This interior is a [Jordan domain](../../filled-quadratic-julia-sets/results/simultaneous.md).
It is completely invariant since $f_c$ is continuous and open and $K_c$
is completely invariant. It contains $z$ and $-z$ for some $z\ne0$, so
the restriction of $f_c$ is not injective. The
[strict Schwarz lemma](../../../theorems/strict-schwarz-noninjective.md)
makes the interior fixed point attracting. If its multiplier is $\lambda$
then the point is $\lambda/2$, which gives the displayed formula with
$|\lambda|<1$. $\blacksquare$
