---
name: A bound for covering dimension
order: 9
when: [normal, countably-paracompact]
status: lean
lean: TopologyByExample.PinchedCylinder.coveringDimLe
---
## Statement

Suppose $X$ is normal and countably paracompact. If $X\times\mathbb R$ has covering dimension at most $n$, then so does $P(d)$.

## Proof

For each $k$ with $d_k\ne d_{k+1}$ put $(d_k,k)$ in $A$ and $(d_{k+1},k)$ in $B$. These are disjoint closed sets. Indeed, each bounded interval of heights meets only finitely many of the pairs. The [normality criterion](normality.md) gives normality of both the cylinder and its quotient. Separate $A$ and $B$ by disjoint open sets $U$ and $V$ in the cylinder.

The complements of $U$ and $V$ cover the cylinder, and neither contains both ends of any nontrivial identification. The [closed projection](closed-projection.md) is therefore a closed embedding on each complement. Their images cover $P(d)$ by two closed subspaces of covering dimension at most $n$. Apply the [closed sum theorem](../../../theorems/covering-dimension-countable-closed-sum.md). $\blacksquare$
