---
name: Hyperconnected submaximal spaces are door spaces
kind: implication
hypotheses: [submaximal, hyperconnected]
conclusion: door
status: lean
lean: TopologyByExample.SubmaximalSpace.door
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md)
[submaximal](../properties/submaximal.md) space is a
[door space](../properties/door.md).

## Proof

A subset with empty interior has dense complement, which is open
by submaximality, so the subset is closed. A subset with nonempty
interior is dense by hyperconnectedness and hence open. $\blacksquare$
