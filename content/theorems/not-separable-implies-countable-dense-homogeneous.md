---
name: Non-separable spaces are vacuously countable dense homogeneous
kind: implication
hypotheses: [~separable]
conclusion: countable-dense-homogeneous
status: lean
lean: TopologyByExample.not_separable_countableDenseHomogeneous
---
## Statement

Every non-[separable](../properties/separable.md) space is vacuously [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

A non-separable space has no countable dense subsets, so the condition that any two countable dense subsets are related by an autohomeomorphism holds vacuously. $\blacksquare$
