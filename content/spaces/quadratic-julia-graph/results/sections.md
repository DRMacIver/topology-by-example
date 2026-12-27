---
name: 'Holomorphic sections through every open part of a fibre'
status: lean
lean: TopologyByExample.exists_holomorphic_julia_section
order: 3
---
## Statement

Let $V\subseteq\mathbb C$ be open and meet $J_c$. There is a
neighbourhood $U$ of $c$, a holomorphic function $s$ on $U$ and an
integer $n\ge0$ such that for all $b\in U$,
$$
s(b)\in J_b\cap V,\qquad f_b^{n+2}(s(b))=f_b^n(s(b)).
$$

## Proof

*A moving target.* Choose a [moving repelling point](../../../families/quadratic-julia-sets/results/short-cycles.md)
$g$ of period one or two with $-g(c)\ne c$. Indeed for $|c|>1/4$
use the repelling fixed point in that construction. If $g(c)=-c$
the fixed point equation gives $c(c+2)=0$, so $c=-2$.
Use the other fixed point $-1$ there and continue it nearby. For
$|c|\le1/4$ use the point of period two. If it were $-c$ then
$|f_c(-c)|\le5/16$ and the multiplier $4g(c)f_c(g(c))$ would
have modulus less than one.

*An unramified backward orbit.* The point $-g(c)$ has the same image
as $g(c)$ and is distinct from it. Since the map is injective on the
set of periodic points, $-g(c)$ is nonperiodic. It has two distinct
preimages, so [one of them](../../../theorems/nonperiodic-predecessor.md),
say $w$, is missed by the entire forward orbit of zero. Both $-g(c)$
and $w$ are Julia points by complete invariance. Continue $w$ locally
by taking a square root of $-g(b)-b$.

*Hitting $V$.* The [backward orbit of $w$](../../../families/quadratic-julia-sets/results/backward-orbits.md)
meets $V$, say at $x$ with $f_c^k(x)=w$. No step passes through zero,
so one can take successive local holomorphic square roots, choosing
the branches through this orbit. Shrink the parameter disc to keep
the resulting $s(b)$ in $V$. Complete invariance puts $s(b)$ on $J_b$.
After $k+2$ steps it reaches $f_b(g(b))$, so $n=k+2$ works. $\blacksquare$
