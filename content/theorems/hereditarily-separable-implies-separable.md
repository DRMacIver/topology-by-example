---
name: Hereditarily separable spaces are separable
kind: implication
hypotheses:
- hereditarily-separable
conclusion: separable
status: lean
lean: TopologyByExample.CompactHausdorff.hereditarilySeparable_separable
---
## Statement

Every [hereditarily separable](../properties/hereditarily-separable.md) space is [separable](../properties/separable.md).

## Proof

Apply hereditary separability to the whole space as a subspace of itself. $\blacksquare$
