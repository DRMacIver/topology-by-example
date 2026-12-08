---
name: Spaces with the fixed-point property are connected
kind: implication
hypotheses:
- fixed-point-property
conclusion: connected
status: lean
lean: TopologyByExample.PolishSpaces.fixedPointProperty_preconnected
---
## Statement

Every space with the [fixed-point property](../properties/fixed-point-property.md) is [connected](../properties/connected.md).

## Proof

If $X = U \cup V$ were a partition into two disjoint nonempty open sets with $u \in U$ and $v \in V$, the continuous map sending $U$ to $v$ and $V$ to $u$ would have no fixed point. $\blacksquare$
