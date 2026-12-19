---
name: Tightness in compactly generated spaces of countable dimension
kind: implication
hypotheses: [countable-spread, k2-space, countable-dimensional]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.CompactRadialLayers.tight_of_countableDimensional
---
## Statement

Let $X$ be [compactly generated](../properties/k2-space.md) and
[countable-dimensional](../properties/countable-dimensional.md).
If $X$ has [countable spread](../properties/countable-spread.md),
then $X$ has [countable tightness](../properties/countable-tightness.md).

## Proof

For $S\subseteq X$ let $A$ be the union of the closures of all
countable subsets of $S$. Each countable subset of $A$ lies in the
closure of a single countable subset of $S$, by taking a countable
union. Its closure is therefore contained in $A$.

By [countable spread](countable-closures-compact-intersections.md),
$A$ satisfies the closedness criterion for
[countable dimension](compact-tests-countable-dimension.md).
Thus $A$ is closed and contains $S$, so $A=\overline S$. $\blacksquare$
