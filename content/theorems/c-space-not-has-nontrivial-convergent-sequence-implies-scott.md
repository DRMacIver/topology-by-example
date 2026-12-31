---
name: '$C$-spaces with no nontrivial convergent sequence carry the Scott topology'
kind: implication
hypotheses: [c-space, ~has-nontrivial-convergent-sequence]
conclusion: scott
status: lean
lean: TopologyByExample.scottTopologySpace_of_cSpace_of_not_hasNontrivialConvergentSequence
---
## Statement

Every [$C$-space](../properties/c-space.md) that [has no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md) carries the [Scott topology](../properties/scott.md) of its specialisation preorder.

## Proof

The Kolmogorov quotient $X_0$ is a [$C$-space](kolmogorov-quotient-c-space.md).
It has no nontrivial convergent sequence, since
[any such sequence would lift to $X$](kolmogorov-quotient-has-nontrivial-convergent-sequence.md).
Every [$T_0$ space with no nontrivial convergent sequence is a $d$-space](t0-not-has-nontrivial-convergent-sequence-implies-d-space.md), and every [$C$-space that is a $d$-space carries the Scott topology](c-space-d-space-implies-scott.md) of its specialisation order. The [Scott topology passes back to $X$](kolmogorov-quotient-scott.md). $\blacksquare$
