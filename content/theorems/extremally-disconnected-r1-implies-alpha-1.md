---
name: Extremally disconnected R₁ spaces are α₁
kind: implication
hypotheses: [extremally-disconnected, r1]
conclusion: alpha-1
status: lean
lean: TopologyByExample.QuotientImplications.alphaOne_of_extremallyDisconnected
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md) [R₁](../properties/r1.md) space is [α₁](../properties/alpha-1.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [is extremally disconnected](kolmogorov-quotient-extremally-disconnected.md).

A Hausdorff space is [locally Hausdorff](t2-implies-locally-hausdorff.md), and an extremally disconnected locally Hausdorff space [is sequentially discrete](extremally-disconnected-locally-hausdorff-implies-sequentially-discrete.md). So $X_0$ is sequentially discrete. A sequentially discrete space [has no nontrivial convergent sequence](sequentially-discrete-implies-not-has-nontrivial-convergent-sequence.md), and such a space [is α₁](not-has-nontrivial-convergent-sequence-implies-alpha-1.md). Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-alpha-1.md). $\blacksquare$
