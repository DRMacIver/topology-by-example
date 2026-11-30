---
name: Completely normal spaces are normal
kind: implication
hypotheses: [completely-normal]
conclusion: normal
status: lean
lean: instance
cross_ids:
  pi-base: [T000036]
  mathlib: CompletelyNormalSpace.toNormalSpace
---
## Statement

Every [completely normal](../properties/completely-normal.md) space is
[normal](../properties/normal.md).

## Proof

Two disjoint closed sets $A$ and $B$ are separated, since
$\overline{A} \cap B = A \cap B = \emptyset$ and
$A \cap \overline{B} = A \cap B = \emptyset$. So they have disjoint open
neighbourhoods. $\blacksquare$
