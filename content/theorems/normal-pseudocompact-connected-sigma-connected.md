---
name: Connected pseudocompact normal spaces are σ-connected
kind: implication
hypotheses: [normal, pseudocompact, connected]
conclusion: sigma-connected
status: lean
lean: TopologyByExample.NormalClosedPartitions.pseudocompact
---
## Statement

Every [connected](../properties/connected.md)
[pseudocompact](../properties/pseudocompact.md)
[normal](../properties/normal.md) space is
[σ-connected](../properties/sigma-connected.md).

## Proof

For a countable closed partition $(F_n)$ choose a continuous map $g$
to a countable product of real lines
[separating its pieces](normal-countable-closed-partition-image.md).
The image $Y=g(X)$ is connected and pseudocompact. Since $Y$ is metrizable,
it is completely regular and metacompact, hence
[compact](completely-regular-pseudocompact-metacompact-implies-compact.md).

The closures in $Y$ of the sets $g(F_n)$ form a disjoint closed cover.
By [Sierpiński's theorem](sierpinski-theorem.md) at most one of them is
nonempty. Thus at most one of the original pieces is nonempty. $\blacksquare$
