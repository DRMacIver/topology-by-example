---
name: R₀ spaces with no nontrivial convergent sequence have torsion-free fundamental groups
kind: implication
hypotheses: [~has-nontrivial-convergent-sequence, r0]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.QuotientImplications.torsionFreeFundamentalGroupSpace_of_no_sequence
---
## Statement

Every [R₀](../properties/r0.md) space with [no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md) has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₀, [the space $X_0$ is T₁](kolmogorov-quotient-r0.md).

Convergent sequences [lift from the quotient](kolmogorov-quotient-has-nontrivial-convergent-sequence.md), so $X_0$ has no nontrivial convergent sequence. A T₁ space with this property [is sequentially discrete](not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete.md), hence [totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md). A totally path disconnected space [has torsion-free fundamental groups](totally-path-disconnected-implies-torsion-free-fundamental-group.md), so $X_0$ does. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-torsion-free-fundamental-group.md). $\blacksquare$
