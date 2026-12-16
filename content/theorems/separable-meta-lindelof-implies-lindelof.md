---
name: Separable meta-Lindelöf spaces are Lindelöf
kind: implication
hypotheses: [separable, meta-lindelof]
conclusion: lindelof
status: lean
lean: TopologyByExample.lindelof_of_separable_metaLindelof
---
## Statement

Every [separable](../properties/separable.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space is
[Lindelöf](../properties/lindelof.md).

## Proof

Choose a countable dense set $D$. Given an open cover, take a
point-countable open refinement. Every nonempty member contains a
point of $D$, and each point of $D$ belongs to only countably many
members. There are therefore only countably many nonempty members.
Choosing an original open set containing each of them gives a
countable subcover. $\blacksquare$
