---
name: Spaces containing a copy of $\beta\mathbb{N}$ are not completely normal
kind: implication
hypotheses:
- contains-beta-nat
conclusion: ~completely-normal
status: lean
lean: TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal
---
## Statement

No [completely normal](../properties/completely-normal.md) space [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md).

## Proof

Complete normality is hereditary to arbitrary subspaces, and $\beta\mathbb{N}$ is not completely normal. $\blacksquare$
