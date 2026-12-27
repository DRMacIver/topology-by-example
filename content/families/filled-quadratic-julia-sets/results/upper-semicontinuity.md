---
name: 'Upper semicontinuity of the filled sets'
status: lean
lean: TopologyByExample.isOpen_setOf_filledJuliaSet_subset
order: 21
---
## Statement

For any open $U$ in the plane the set $\{c:K_c\subseteq U\}$ is open.

## Proof

The graph of the filled sets is closed. Indeed membership of $(c,z)$
requires $|f_c^n(z)|\le\max(2,|c|)$ for every $n\ge0$, by the
[escape estimate](parameter-bound.md), and these bounds suffice.
Intersect this graph with $\mathbb C\times U^c$. The escape estimate
bounds the second coordinates over each compact set of parameters,
so the [projection onto the parameter plane is closed](../../../theorems/closed-projection-compact-bounds.md).
Its complement is the required open set. $\blacksquare$
