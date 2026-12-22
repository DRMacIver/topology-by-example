---
name: Closed partitions in core-compact locally connected normal spaces
kind: implication
hypotheses: [normal, connected, locally-connected, core-compact]
conclusion: sigma-connected
status: lean
lean: TopologyByExample.NormalClosedPartitions.core
---
## Statement

Every [connected](../properties/connected.md),
[locally connected](../properties/locally-connected.md),
[core-compact](../properties/core-compact.md)
[normal](../properties/normal.md) space is
[σ-connected](../properties/sigma-connected.md).

## Proof

Apply core-compactness to the open set $X$. Each point has an open
neighbourhood $V$ way below $X$, so every open cover of $X$ has finitely
many members covering $V$. The
[neighbourhood criterion](normal-local-closed-partition-test.md)
now gives σ-connectedness. $\blacksquare$
