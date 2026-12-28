---
name: 'Where boundedness is jointly stable'
status: lean
lean: TopologyByExample.mem_interior_quadraticFilledJuliaGraph_iff
order: 4
---
## Statement

A pair $(c,z)$ lies in the interior of $\mathcal K$ if and only if
$c\notin\partial M$ and $z\in\operatorname{int}K_c$.

## Proof

Remove the [frontier](../../quadratic-julia-graph-closure/results/fibres.md)
from the closed graph. This removes every fibre over $\partial M$,
and just $J_c$ from each other fibre. Over the exterior of $M$
the [Cantor fibres](../../../families/quadratic-julia-sets/results/cantor.md)
have empty interior. $\blacksquare$
