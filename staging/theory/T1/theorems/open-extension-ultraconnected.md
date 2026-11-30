---
name: An open extension is ultraconnected
kind: transfer
operator: open-extension
clauses:
  - [result.ultraconnected]
status: lean
lean: TopologyByExample.OpenExtension.instUltraconnectedSpace
---
## Statement

$X^{\triangledown}$ is [ultraconnected](../properties/ultraconnected.md).

## Proof

A nonempty closed set has a complement other than $X^{\triangledown}$, which is open and so misses $p$. So every nonempty closed set contains $p$, and no two of them are disjoint. $\blacksquare$
