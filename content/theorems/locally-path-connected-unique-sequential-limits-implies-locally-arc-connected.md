---
name: Locally path-connected spaces with unique sequential limits are locally arc connected
kind: implication
hypotheses: [locally-path-connected, unique-sequential-limits]
conclusion: locally-arc-connected
status: lean
lean: TopologyByExample.locallyArcConnectedSpace_of_uniqueSequentialLimitsSpace
---
## Statement

Every [locally path-connected](../properties/locally-path-connected.md) space
with [unique sequential limits](../properties/unique-sequential-limits.md) is
[locally arc connected](../properties/locally-arc-connected.md).

## Proof

Let $U$ be an open neighbourhood of $x \in X$. Because $X$ is locally path
connected, the path component $V$ of $x$ in $U$ is an open path-connected
neighbourhood of $x$ contained in $U$. As a subspace of $X$, $V$ has unique
sequential limits, so $V$ is arc connected by the theorem that
[path-connected spaces with unique sequential limits are arc connected](path-connected-unique-sequential-limits-implies-arc-connected.md).
$\blacksquare$
