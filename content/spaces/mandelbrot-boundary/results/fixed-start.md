---
name: 'Nearby Julia sets through a prescribed point'
status: lean
lean: TopologyByExample.mem_closure_setOf_mem_juliaSet_of_mem_frontier
order: 44
---
## Statement

Let $c\in B$ and let $z$ belong to the [filled Julia set](../../../families/filled-quadratic-julia-sets/index.md)
$K_c$. Then
$$
c\in\overline{\{b\in\mathbb C:z\in J_b\}}.
$$
The starting point $z$ stays fixed as the parameter varies.

## Proof

Consider $M_z=\{b:z\in K_b\}$. If $c$ is interior to $M_z$, use nearby
parameters outside $M$, where
[$J_b=K_b$](../../../families/quadratic-julia-sets/results/cantor.md).
This gives the required approximation.

Otherwise $c$ lies on the boundary of $M_z$. Take two distinct
[holomorphic targets](../../../families/quadratic-julia-sets/results/short-cycles.md)
lying on $J_b$ near $c$. If no nearby $J_b$ contained $z$, then
the holomorphic functions $b\mapsto f_b^n(z)$ would omit both targets
by complete invariance of the Julia sets. Normalise the targets to
$0,1$ by an affine change depending holomorphically on $b$. The
normalised functions are uniformly bounded at $c$, so Schottky's
theorem gives a uniform bound on a smaller disc. Undoing the change
would put $c$ in the interior of $M_z$, a contradiction. $\blacksquare$
