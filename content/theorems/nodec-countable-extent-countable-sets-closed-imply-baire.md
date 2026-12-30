---
name: Baire category for nodec weak P-spaces of countable extent
kind: implication
hypotheses: [nodec, countable-extent, countable-sets-closed]
conclusion: baire
status: lean
lean: TopologyByExample.NodecSpace.baire_of_countableExtent
---
## Statement

Every [nodec](../properties/nodec.md) space of
[countable extent](../properties/countable-extent.md) in which
[countable sets are closed](../properties/countable-sets-closed.md)
is [Baire](../properties/baire.md).

## Proof

Every meagre set $M$ is [countable](meagre-nodec-countable-extent-imply-countable.md).
If $x$ lies in its interior, then $M\setminus\{x\}$ is closed,
making $x$ isolated. No nowhere dense set contains an isolated
point, so this is impossible. $\blacksquare$
