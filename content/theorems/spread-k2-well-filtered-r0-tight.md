---
name: Tightness in well-filtered compactly generated R₀ spaces of countable spread
kind: implication
hypotheses: [k2-space, well-filtered, r0, countable-spread]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.CompactRadialLayers.tight_of_wellFiltered_r0
lean_proof: "@TopologyByExample.CompactRadialLayers.tight_of_wellFiltered_r0 X t h1 h2 h3 h4"
---
## Statement

A [well-filtered](../properties/well-filtered.md)
[compactly generated](../properties/k2-space.md)
[R₀](../properties/r0.md) space of
[countable spread](../properties/countable-spread.md)
has [countable tightness](../properties/countable-tightness.md).

## Proof

Given $S\subseteq X$, let $A$ be the union of the closures of the
countable subsets of $S$. Every countable subset of $A$ lies in the closure
of a countable subset of $S$, by taking a countable union.
Thus $A$ contains the closures of its countable subsets.

By [countable spread](countable-closures-compact-intersections.md),
$A$ is sequentially closed and intersects every compact set in a
compact set. Hence $A$ is [closed](compact-tests-well-filtered-r0.md).
Since $S\subseteq A\subseteq\overline S$, we have $A=\overline S$.
$\blacksquare$
