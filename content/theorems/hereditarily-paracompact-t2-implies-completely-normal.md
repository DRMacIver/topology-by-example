---
name: Hereditarily paracompact Hausdorff spaces are completely normal
kind: implication
hypotheses:
- hereditarily-paracompact
- t2
conclusion: completely-normal
status: lean
lean: TopologyByExample.CompactHausdorff.hereditarilyParacompact_t2_completelyNormal
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md) [Hausdorff](../properties/t2.md) space is [completely normal](../properties/completely-normal.md).

## Proof

Given separated sets $A, B \subseteq X$, the open subspace $W = X \setminus (\overline{A} \cap \overline{B})$ contains $A \cup B$ and is paracompact and Hausdorff, hence normal. Separating the disjoint closed subsets $\overline{A} \cap W$ and $\overline{B} \cap W$ in $W$ yields disjoint open sets in $W$ (hence open in $X$) separating $A$ and $B$. $\blacksquare$
