---
name: 'Locally separable meta-Lindelöf spaces are para-Lindelöf'
kind: implication
hypotheses: [meta-lindelof, locally-separable]
conclusion: para-lindelof
status: lean
lean: TopologyByExample.LocallySeparableSpace.paraLindelof
---
## Statement

Every [locally separable](../properties/locally-separable.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space is
[para-Lindelöf](../properties/para-lindelof.md).

## Proof

Take a point-countable open refinement of an arbitrary open cover.
At each point choose a separable neighbourhood $S$ and a countable
dense subset $D$ of $S$. Every member of the refinement meeting $S$
has a nonempty open trace there, so it meets $D$. Only countably many
members contain each point of $D$, and thus only countably many meet
$S$. This proves local countability of the refinement. $\blacksquare$
