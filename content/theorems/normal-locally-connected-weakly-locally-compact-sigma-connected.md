---
name: Closed partitions in weakly locally compact locally connected normal spaces
kind: implication
hypotheses: [normal, connected, locally-connected, weakly-locally-compact]
conclusion: sigma-connected
status: lean
lean: TopologyByExample.NormalClosedPartitions.weak
---
## Statement

Every [connected](../properties/connected.md),
[locally connected](../properties/locally-connected.md),
[weakly locally compact](../properties/weakly-locally-compact.md)
[normal](../properties/normal.md) space is
[σ-connected](../properties/sigma-connected.md).

## Proof

At each point take the interior $V$ of a compact neighbourhood. Every
open cover of $X$ has a finite subfamily covering the compact neighbourhood
and hence covering $V$. The
[neighbourhood criterion](normal-local-closed-partition-test.md)
now gives σ-connectedness. $\blacksquare$
