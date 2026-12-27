---
name: 'Shrinking almost Lindelöf spaces are Lindelöf'
kind: implication
hypotheses: [shrinking, almost-lindelof]
conclusion: lindelof
status: lean
lean: TopologyByExample.AlmostLindelofSpace.lindelof_of_shrinking
---
## Statement

Every [shrinking](../properties/shrinking.md)
[almost Lindelöf](../properties/almost-lindelof.md) space is
[Lindelöf](../properties/lindelof.md).

## Proof

Given an open cover $\mathcal U$, take an open cover $(W_U)_{U\in\mathcal U}$
with $\overline{W_U}\subseteq U$ for each $U$. By almost Lindelöfness,
countably many of the $\overline{W_U}$ suffice to cover the space.
Retain the corresponding members of $\mathcal U$. $\blacksquare$
