---
name: "Unique sequential limits, Locally path connected implies Locally injectively path connected"
kind: implication
hypotheses: [unique-sequential-limits, locally-path-connected]
conclusion: locally-injectively-path-connected
status: lean
lean: TopologyByExample.locallyInjectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace
---
## Statement

Every [locally path connected](../properties/locally-path-connected.md) space with [unique sequential limits](../properties/unique-sequential-limits.md) is [locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

Let $X$ be such a space, $x \in X$, and $U$ an open set containing $x$. Since $X$ is
[locally path connected](../properties/locally-path-connected.md), there is an open path
connected set $V$ with $x \in V \subseteq U$. A sequence converging to two points of the subspace
$V$ also converges to both in $X$, so $V$ has unique sequential limits. A
[path connected space with unique sequential limits is injectively path connected](path-connected-unique-sequential-limits-implies-injectively-path-connected.md),
so $V$ is injectively path connected. $\blacksquare$
