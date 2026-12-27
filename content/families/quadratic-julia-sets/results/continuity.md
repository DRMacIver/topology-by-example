---
name: 'Points of continuity of the Julia set'
status: lean
lean: TopologyByExample.continuousAt_quadraticJuliaCompact_iff
order: 37
---
## Statement

In the Hausdorff metric, $b\mapsto J_b$ is continuous at $c$ if and only if
$$
c\notin\partial M\quad\text{or}\quad \operatorname{int}K_c=\varnothing.
$$

## Proof

If $K_c$ has empty interior, then $J_c=K_c$.
[Lower semicontinuity of $J$](lower-semicontinuity.md) makes
nearby Julia sets meet every member of any prescribed finite list
of open sets meeting $J_c$. By
[upper semicontinuity of $K$](../../filled-quadratic-julia-sets/results/upper-semicontinuity.md),
nearby Julia sets also lie in any prescribed open neighbourhood
of $J_c$. These two assertions give continuity.

If $c\notin\partial M$, the
[closed critical orbit misses $J_c$](../../../spaces/mandelbrot-boundary/results/critical-closure.md).
As in that proof, some iterate expands along $J_c$. For each
$z\in\operatorname{int} K_c$, remove a sufficiently thin open collar
of $J_c$ from $K_c$ to leave a compact neighbourhood of $z$
mapped into its own interior by this iterate. The trapping property
persists for nearby parameters. Thus the interior is stable under
simultaneous changes in $c$ and $z$, and the
[stable interior criterion](../../../theorems/compact-sets-stable-interior.md)
applies with the two semicontinuity results above.

Finally suppose $c\in\partial M$ and $z\in\operatorname{int}K_c$.
The open set $\mathbb C\setminus\{z\}$ contains $J_c$, but
[arbitrarily nearby Julia sets contain $z$](../../../spaces/mandelbrot-boundary/results/fixed-start.md).
This rules out continuity. $\blacksquare$
