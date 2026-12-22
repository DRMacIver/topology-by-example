---
name: Biconnected spaces are semilocally simply connected
kind: implication
hypotheses: [biconnected]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.BiconnectedSpace.semiSimple
---
## Statement

Every [biconnected](../properties/biconnected.md) space is
[semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

At each $x\in X$ the [fundamental group is trivial](biconnected-positive-homotopy-groups.md).
Every loop based at $x$ therefore contracts in $X$ fixing $x$, so the
whole space works as the neighbourhood. $\blacksquare$
