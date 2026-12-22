---
name: Tightness in well-filtered compactly generated $T_D$-spaces
kind: implication
hypotheses: [countable-spread, k2-space, well-filtered, t-d]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.CompactRadialLayers.tight_of_wellFiltered_td
---
## Statement

Let $X$ be [compactly generated](../properties/k2-space.md) and
[well-filtered](../properties/well-filtered.md) with
[locally closed singletons](../properties/t-d.md).
If $X$ has [countable spread](../properties/countable-spread.md),
then $X$ has [countable tightness](../properties/countable-tightness.md).

## Proof

For $S\subseteq X$ let $A$ be the union of the closures of all
countable subsets of $S$. Each countable subset of $A$ lies in the
closure of a single countable subset of $S$, by taking a countable
union. Its closure is therefore contained in $A$.

By [countable spread](countable-closures-compact-intersections.md),
$A$ satisfies the closedness criterion for
[well-filtered spaces with locally closed points](compact-tests-well-filtered-td.md).
Thus $A$ is closed and contains $S$, so $A=\overline S$. $\blacksquare$
