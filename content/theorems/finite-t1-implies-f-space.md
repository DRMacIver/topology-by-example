---
name: Finite T₁ spaces are F-spaces
kind: implication
hypotheses:
- finite
- t1
conclusion: f-space
status: lean
lean: TopologyByExample.CompactHausdorff.finite_t1_fSpace
---
## Statement

Every [finite](../properties/finite.md) [T₁](../properties/t1.md) space is an [F-space](../properties/f-space.md).

## Proof

A finite $T_1$ space is discrete, so every subset equals its own closure. $\blacksquare$
