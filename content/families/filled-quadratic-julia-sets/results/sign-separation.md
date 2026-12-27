---
name: 'Opposite signs distinguish bounded orbits'
status: lean
lean: TopologyByExample.eq_of_compatible_signs
order: 27
---
## Statement

If $c\le -2$ is real, then for any distinct $x,y\in K_c$ there
is $n\ge 0$ with $f_c^n(x)f_c^n(y)<0$.

## Proof

All the iterates are [real](real-orbits.md). Suppose the two
orbits always have compatible weak signs. Squaring is strictly
monotone on each closed half-line. Each point of the open interval
between $x$ and $y$ thus remains strictly between the two orbits
at each step. Its orbit is bounded and can never meet $0$.

This is impossible if $c<-2$, since the [Cantor set](shift.md)
$K_c$ contains no nondegenerate interval. At $c=-2$ the [backward orbit](../../quadratic-julia-sets/results/backward-orbits.md)
of $0$ is dense in $J_{-2}=[-2,2]$, again a contradiction. $\blacksquare$
