---
name: "Ultranormal covers of normal Q-spaces"
kind: general
concerns: {properties: [normal, every-subset-gdelta, ultranormal]}
status: lean
lean: TopologyByExample.EverySubsetGDelta.ultranormal_of_iUnion
---
## Statement

A [normal](../properties/normal.md) [Q-space](../properties/every-subset-gdelta.md)
covered by countably many [ultranormal](../properties/ultranormal.md)
subspaces is ultranormal.

## Proof

Write each member of the cover as a
[countable union of closed sets](../properties/every-subset-gdelta.md).
Each piece is a closed subspace of an ultranormal space, hence
ultranormal. Indeed a disjoint closed pair in the piece is
closed in the larger space and a clopen separator there
restricts to one in the piece. The pieces thus form a countable
closed cover, so apply the [closed sum theorem](ultranormal-closed-sum.md). $\blacksquare$
