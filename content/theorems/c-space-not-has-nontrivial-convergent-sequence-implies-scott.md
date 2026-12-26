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

Pass to the Kolmogorov quotient $X_0$, which remains a $C$-space without any nontrivial convergent sequence (both properties are defined via saturated open sets, so they pass between $X$ and $X_0$). Every [$T_0$ space with no nontrivial convergent sequence is a $d$-space](t0-not-has-nontrivial-convergent-sequence-implies-d-space.md), and every [$C$-space that is a $d$-space carries the Scott topology](c-space-d-space-implies-scott.md) of its specialisation order. Pulling back open sets along the Kolmogorov quotient map shows that $X$ carries the Scott topology as well. $\blacksquare$
