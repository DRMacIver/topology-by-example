---
name: Non-contractible compact connected one-dimensional CW-complexes lack the fixed-point property
kind: implication
hypotheses:
- cw-complex
- connected
- compact
- dim-at-most-one
- ~contractible
- ~subsingleton
conclusion: ~fixed-point-property
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_not_contractible_not_fixedPointProperty
---
## Statement

No non-subsingleton, [non-contractible](../properties/contractible.md) [compact](../properties/compact.md) [connected](../properties/connected.md) [CW-complex](../properties/cw-complex.md) of [covering dimension at most one](../properties/dim-at-most-one.md) has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

A non-contractible finite connected multigraph is not a tree, so it has at least as many edges as vertices and therefore contains an open $1$-cell $e^\circ$ whose deletion leaves a path-connected closed complement $C = X \setminus e^\circ$. Collapsing $C$ to a single point gives a continuous map $q : X \to S^1$, while concatenating $e$ with a path in $C$ between its endpoints yields a continuous section $s : S^1 \to X$ with $q \circ s = \mathrm{id}_{S^1}$. Because $S^1$ is a retract of $X$ and admits a fixed-point-free rotation, $X$ lacks the fixed-point property. $\blacksquare$
