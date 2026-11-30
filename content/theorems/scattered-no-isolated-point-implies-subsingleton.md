---
name: A scattered space with no isolated point has at most one point
kind: implication
hypotheses: [scattered, ~has-isolated-point]
conclusion: subsingleton
status: lean
lean: TopologyByExample.subsingleton_of_scatteredSpace_of_not_hasIsolatedPoint
---
## Statement

Every [scattered](../properties/scattered.md) space that
[has no isolated point](../properties/has-isolated-point.md) has
[at most one point](../properties/subsingleton.md).

## Proof

We show that such a space $X$ is empty. If $X$ were nonempty, then, being
scattered, the nonempty subset $X$ would have a point $x$ isolated in $X$: an
open set $U$ with $U \cap X = \{x\}$. Then $\{x\} = U$ is open, and $x$ is an
isolated point of $X$, a contradiction. So $X$ is empty, and in particular has
at most one point. $\blacksquare$
