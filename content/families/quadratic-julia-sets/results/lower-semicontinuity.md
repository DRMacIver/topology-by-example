---
name: 'Lower semicontinuity of Julia sets'
status: lean
lean: TopologyByExample.isOpen_setOf_juliaSet_inter_nonempty
order: 35
---
## Statement

For any open $U$ in the plane the set $\{c:J_c\cap U\ne\varnothing\}$ is open.

## Proof

Each quadratic has a fixed point whose full backward orbit contains
at least two points. If $c\ne0$ take any fixed point and its negative.
At $c=0$ use $1$ and $-1$. Every disc meeting $J_c$ meets that
backward orbit, since otherwise Schottky's theorem gives a
uniform bound for all iterates near a Julia point, as in the
[backward orbit proof](backward-orbits.md).

Thus any open set meeting $J_c$ meets $P_{n,1}(c)$ for some $n$.
By [continuity of the finite return sets](finite-returns.md)
the open set still meets $P_{n,1}(b)\subseteq K_b$ at nearby
parameters. For each fixed $w$, the condition $w\in K_b$ is closed
by the [escape test](../../filled-quadratic-julia-sets/results/upper-semicontinuity.md).
Now apply the [moving boundary lemma](../../../theorems/moving-frontier-intersections.md)
to the locally connected plane. $\blacksquare$
