---
name: Extremally disconnected R₁ spaces have torsion-free fundamental groups
kind: implication
hypotheses: [extremally-disconnected, r1]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.QuotientImplications.torsionFreeFundamentalGroupSpace_of_extremallyDisconnected
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md) [R₁](../properties/r1.md) space has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [is extremally disconnected](kolmogorov-quotient-extremally-disconnected.md).

A Hausdorff space is [locally Hausdorff](t2-implies-locally-hausdorff.md), and an extremally disconnected locally Hausdorff space [is sequentially discrete](extremally-disconnected-locally-hausdorff-implies-sequentially-discrete.md). So $X_0$ is sequentially discrete, hence [totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md). A totally path disconnected space [has torsion-free fundamental groups](totally-path-disconnected-implies-torsion-free-fundamental-group.md), so $X_0$ does. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-torsion-free-fundamental-group.md). $\blacksquare$
