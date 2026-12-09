---
name: KC spaces with a basis of compact open sets are zero-dimensional
kind: implication
hypotheses: [kc-space, compact-open-basis]
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.zeroDimensionalSpace_of_kcSpace_of_prespectral
---
## Statement

Every [KC](../properties/kc-space.md) space that [has a basis of compact open sets](../properties/compact-open-basis.md) is [zero-dimensional](../properties/zero-dimensional.md).

## Proof

In a KC space every compact open set is closed and hence clopen, so a base of compact open sets is a base of clopen sets. $\blacksquare$
