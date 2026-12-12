---
name: The Alexandroff duplicate of a nonempty space is disconnected
kind: transfer
operator: alexandroff-duplicate
conditions: [arg1.nonempty]
clauses:
  - [~result.connected]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.not_preconnectedSpace
---
## Statement

If $X$ is nonempty, its [Alexandroff duplicate](../operators/alexandroff-duplicate.md)
is [disconnected](../properties/connected.md).

## Proof

Any outer singleton is clopen, and its complement contains the
corresponding inner point. $\blacksquare$
