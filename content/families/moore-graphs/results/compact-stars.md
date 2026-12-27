---
name: 'Compactness of a star'
order: 9
status: lean
lean: TopologyByExample.MooreGraphs.Data.compact_star_iff
---
## Statement

A star $B(x,k)$ is compact if and only if
$B(x,k)\setminus B(x,n)$ is finite for every $n\in\mathbb N$.

## Proof

*Sufficiency.* A member of an open cover containing $v_x$
covers the trace of some $B(x,n)$. The remaining finitely many
points need only finitely many more members.

*Necessity.* The difference is a closed subset of the compact
star and consists of isolated edges. Its singleton cover has a
finite subcover. $\blacksquare$
