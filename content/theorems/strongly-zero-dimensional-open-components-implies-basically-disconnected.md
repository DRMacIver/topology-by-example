---
name: Strongly zero-dimensional spaces with open components are basically disconnected
kind: implication
hypotheses: [strongly-zero-dimensional, open-components]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.basicallyDisconnected_of_openComponents
---
## Statement

Strongly zero-dimensional spaces with open components are basically disconnected.

## Proof

If a continuous real function takes distinct values on a connected
set, the two corresponding fibres are disjoint zero sets. A clopen
separator would disconnect the set. Thus every such function is
constant on each connected component.

Since components are open, every cozero set and its complement
are unions of open sets. The cozero set is thus already clopen,
so its closure is open. $\blacksquare$
