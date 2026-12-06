---
name: Hausdorff spaces containing a copy of $\beta\mathbb{N}$ are not sequentially compact
kind: implication
hypotheses:
- contains-beta-nat
- t2
conclusion: ~sequentially-compact
status: lean
lean: TopologyByExample.CompactHausdorff.containsBetaNat_t2_not_seqCompact
---
## Statement

No [sequentially compact](../properties/sequentially-compact.md) [Hausdorff](../properties/t2.md) space [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md).

## Proof

An embedded copy of the compact space $\beta\mathbb{N}$ in a Hausdorff space is closed, and sequential compactness is inherited by closed subspaces; yet $\beta\mathbb{N}$ is not sequentially compact. $\blacksquare$
