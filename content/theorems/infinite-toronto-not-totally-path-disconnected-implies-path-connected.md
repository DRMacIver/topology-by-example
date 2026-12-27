---
name: One nonconstant path forces path connectedness in infinite Toronto spaces
kind: implication
hypotheses: [toronto, ~finite, ~totally-path-disconnected]
conclusion: path-connected
status: lean
lean: TopologyByExample.TorontoSpace.pathPreconnected_of_not_totally
---
## Statement

An infinite [Toronto space](../properties/toronto.md) that is not
[totally path disconnected](../properties/totally-path-disconnected.md)
is [path connected](../properties/path-connected.md).

## Proof

Call a subset of $X$ full if it has cardinality $|X|$. Let $S$ be
the union of the nonsingleton path components. Its complement cannot
be full. Otherwise it would be homeomorphic to $X$ and contain a
path joining distinct points. Thus $S$ is full.

Every pair of points joined in $X$ can be joined inside its path
component. Consequently $S$ has no singleton path components. Since
$S$ is homeomorphic to $X$, neither does $X$.

For any path component $P$, its complement cannot be full. Otherwise
adjoining a single point of $P$ to that complement would yield a
full subspace having a singleton path component. Hence the complements
of any two components each have size less than $|X|$. Their union
still has size less than $|X|$, so the components intersect and must
coincide. $\blacksquare$
