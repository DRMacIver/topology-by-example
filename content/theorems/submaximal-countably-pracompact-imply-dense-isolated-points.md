---
name: Countably pracompact submaximal spaces have dense isolated points
kind: implication
hypotheses: [submaximal, countably-pracompact]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.SubmaximalSpace.denseIsolated_of_countablyPracompact
---
## Statement

A [countably pracompact](../properties/countably-pracompact.md)
[submaximal](../properties/submaximal.md) space $X$ has
[dense isolated points](../properties/dense-isolated-points.md).

## Proof

Take a dense set $D$ such that every sequence in $D$ has a cluster
point in $X$. If $D$ contained infinitely many nonisolated points
of $X$, the [argument for compact sets](submaximal-compact-nonisolated.md)
would give an infinite subset of $D$ closed and discrete in $X$.
A sequence of distinct points in this subset could have no cluster
point.

Since $X$ is submaximal, $D$ is open. An open set without isolated
points meets $D$ in a finite open set of closed points, by
[$T_{1/2}$](submaximal-implies-t-half.md). If this intersection were
nonempty, deleting all but one of its points would exhibit an isolated
point. By density of $D$, the original open set must be empty.
$\blacksquare$
