---
name: Connected ultranormal spaces are ultraconnected
kind: implication
hypotheses: [connected, ultranormal]
conclusion: ultraconnected
status: lean
lean: TopologyByExample.ultraconnected_of_connected_ultranormal
---
## Statement

Every [connected](../properties/connected.md)
[ultranormal](../properties/ultranormal.md) space is
[ultraconnected](../properties/ultraconnected.md).

## Proof

If two points had disjoint closures, ultranormality would give a clopen
set containing the first closure and missing the second. This set and
its complement would disconnect the space. $\blacksquare$
