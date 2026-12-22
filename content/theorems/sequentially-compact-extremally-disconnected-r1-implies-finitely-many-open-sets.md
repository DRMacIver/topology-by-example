---
name: Sequentially compact extremally disconnected R₁ spaces have finitely many open sets
kind: implication
hypotheses: [sequentially-compact, extremally-disconnected, r1]
conclusion: finitely-many-open-sets
status: lean
lean: TopologyByExample.QuotientImplications.finiteOpens_of_seqCompact_extremallyDisconnected
---
## Statement

Every [sequentially compact](../properties/sequentially-compact.md) [extremally disconnected](../properties/extremally-disconnected.md) [R₁](../properties/r1.md) space has [finitely many open sets](../properties/finitely-many-open-sets.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [is sequentially compact](kolmogorov-quotient-sequentially-compact.md) and [is extremally disconnected](kolmogorov-quotient-extremally-disconnected.md).

A Hausdorff space is [locally Hausdorff](t2-implies-locally-hausdorff.md), and an extremally disconnected locally Hausdorff space [is sequentially discrete](extremally-disconnected-locally-hausdorff-implies-sequentially-discrete.md). So $X_0$ is sequentially discrete. A sequentially discrete sequentially compact space [is finite](sequentially-discrete-sequentially-compact-implies-finite.md). So $X_0$ is finite and has finitely many open sets. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-finitely-many-open-sets.md). $\blacksquare$
