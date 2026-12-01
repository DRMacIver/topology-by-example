---
name: Closed subspaces of realcompact spaces are realcompact
kind: general
status: lean
lean: TopologyByExample.IsClosed.realcompactSpace
references:
- source: gillman-jerison
  locator: Theorem 8.10
concerns:
  properties:
  - realcompact
---
## Statement

Every closed subspace of a realcompact space is realcompact.

## Proof

Choose a closed embedding of the ambient space into a product of real lines. Its restriction to a closed subspace is again a closed embedding, so the [closed-embedding criterion](realcompact-evaluation-criterion.md) applies. $\blacksquare$
