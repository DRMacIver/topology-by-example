---
name: Extremally disconnected R₁ spaces with finitely generated homology have finitely many open sets
kind: implication
hypotheses: [extremally-disconnected, finitely-generated-homology, r1]
conclusion: finitely-many-open-sets
status: lean
lean: TopologyByExample.QuotientImplications.finiteOpens_of_finitelyGeneratedHomology
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md) [R₁](../properties/r1.md) space with [finitely generated homology](../properties/finitely-generated-homology.md) has [finitely many open sets](../properties/finitely-many-open-sets.md), and in particular is compact.

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [is extremally disconnected](kolmogorov-quotient-extremally-disconnected.md) and [has finitely generated total homology](kolmogorov-quotient-finitely-generated-homology.md).

A Hausdorff space is [locally Hausdorff](t2-implies-locally-hausdorff.md), and an extremally disconnected locally Hausdorff space [is sequentially discrete](extremally-disconnected-locally-hausdorff-implies-sequentially-discrete.md). So $X_0$ is sequentially discrete, hence [totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md). A totally path disconnected space with finitely generated homology [is finite](totally-path-disconnected-finitely-generated-homology-implies-finite.md). So $X_0$ is finite and has finitely many open sets. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-finitely-many-open-sets.md). $\blacksquare$
