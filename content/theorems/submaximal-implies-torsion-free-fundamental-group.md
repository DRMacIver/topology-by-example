---
name: 'Submaximal spaces have torsion-free fundamental groups'
kind: implication
hypotheses: [submaximal]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.SubmaximalSpace.torsionFree_fundamentalGroup
---
## Statement

Every [submaximal](../properties/submaximal.md) space has
[torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Each fundamental group is [free](submaximal-free-fundamental-groups.md).
A nonidentity element of a free group is conjugate to a nonempty
cyclically reduced word. Each positive power of that word is already
reduced and nonempty, so the element has infinite order. $\blacksquare$
