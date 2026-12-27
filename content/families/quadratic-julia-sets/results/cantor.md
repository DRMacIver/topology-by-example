---
name: 'The Cantor Julia sets'
status: lean
lean: TopologyByExample.homeomorph_cantor_of_notMem
order: 2
when: [escaping]
---
## Statement

If $c\notin M$, the Julia set $J_c$ is homeomorphic to
$\{0,1\}^{\mathbb N}$.

## Proof

The [shift conjugacy](../../filled-quadratic-julia-sets/results/shift.md)
makes $K_c$ homeomorphic to the binary sequence space. Distinct sequences
are separated by a coordinate, so this space is totally disconnected.
In particular $K_c$ contains no nonempty open disc. As $K_c$ is closed,
$J_c=K_c$. $\blacksquare$
