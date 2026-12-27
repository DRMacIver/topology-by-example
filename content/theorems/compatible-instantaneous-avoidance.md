---
name: Instantaneous avoidance by choosing compatible indices
kind: general
concerns:
  properties: [metrizable, compact]
status: lean
lean: TopologyByExample.UnstablePoint.SmallPushes.instantOn_of_compatible_indices
---
## Statement

Let $a$ be a [homotopically unstable point](unstable-point-localization.md)
of a metric space $X$ and let $Y$ [admit compatible indices](weak-dimension-compatible-indices.md).
For any continuous map $f:Y\to X$ and neighbourhood $U$ of $a$, there
is a homotopy $G$ starting at $f$ with $G(y,t)\ne a$ for all $y$ and
$t>0$. If $f(y)\notin U$ then $G(y,t)=f(y)$ throughout.

## Proof

Write $r_i=1/(i+1)$. Choose deformations $H_i$ of the identity
[supported in](unstable-point-local-invariance.md) $U\cap B(a,r_i)$
and missing $a$ at time one. For each $y$ let $C_i(y)$ consist of all
values obtained by starting at $f(y)$, applying $H_0,\ldots,H_{i-1}$
in order for arbitrary times in $[0,1]$, and applying $H_i$ for time
one. This is a compact set missing $a$.

For each $i$ the sets
$$
E_{ij}=\{y:d(z,a)>r_j\text{ for every }z\in C_i(y)\}
$$
form an increasing open cover of $Y$. Indeed the choices of times
range over a compact cube, so the projection of the closed set of
choices violating the inequality is closed. Compactness of $C_i(y)$
ensures that sufficiently small $r_j$ work.

Choose compatible functions $u_i$ for these covers. At $(y,t)$ run
the successive deformations for times $u_i(y)\min(1,t/r_i)$. At every
positive time some step $i$ runs to completion. Every later step
either runs for zero time or fixes the resulting point by compatibility.
At time zero and whenever $f(y)\notin U$ the value stays $f(y)$.

Thus there is an eventual value $G(y,t)$. Every change from step $n$
onwards starts and ends in $B(a,r_n)$, so the first $n$ steps already
give a continuous map within $2r_n$ of $G$. Uniform convergence proves
continuity. $\blacksquare$
