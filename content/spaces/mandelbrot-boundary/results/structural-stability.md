---
name: 'Structural stability detects the boundary'
status: lean
lean: TopologyByExample.eventually_topologicallyConjugate_juliaMap_iff
order: 48
---
## Statement

For $c\in\mathbb C$, the restrictions of $f_b$ and $f_c$ to their Julia
sets are topologically conjugate for every $b$ in some neighbourhood of $c$
if and only if $c\notin B$. A conjugacy is a homeomorphism $h:J_c\to J_b$
satisfying $h\circ f_c=f_b\circ h$.

## Proof

*Off the boundary.* Use [conjugacy with uniformly close orbits](../../../families/quadratic-julia-sets/results/matched-orbits.md).

*On the boundary.* Even the underlying spaces
[change homeomorphism type](topological-stability.md) arbitrarily close
to $c$, which excludes such a neighbourhood. $\blacksquare$
