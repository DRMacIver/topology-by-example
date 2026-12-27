---
name: 'Connectedness and paths'
status: lean
lean: TopologyByExample.HomogeneousSigma.connectedness
order: 10
---
## Statement

Each of connectedness, path connectedness and total path
disconnectedness holds in $S(X,I)$ if and only if it holds in $X$.

## Proof

*From the factor.* Two tuples lie together in a
[countable sector](sectors.md), hence in a copy of a power of $X$.
If $X$ is connected this gives a connected subset containing both
tuples. If $X$ is path connected use simultaneous coordinate paths
with the same time parameter. If $X$ is totally
path disconnected, the projection of any path is constant in every
coordinate, so the path itself is constant.

*To the factor.* Connectedness and path connectedness descend by
a [coordinate projection](lines.md). A nonconstant path in $X$
would remain nonconstant along a coordinate line. $\blacksquare$
