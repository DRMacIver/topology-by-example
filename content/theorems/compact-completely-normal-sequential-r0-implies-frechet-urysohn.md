---
name: Compact completely normal sequential R₀ spaces are Fréchet–Urysohn
kind: implication
hypotheses: [compact, completely-normal, sequential, r0]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.QuotientImplications.frechetUrysohnSpace_of_compact_completelyNormal
---
## Statement

Every [compact](../properties/compact.md) [completely normal](../properties/completely-normal.md) [sequential](../properties/sequential.md) [R₀](../properties/r0.md) space is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₀, [the space $X_0$ is T₁](kolmogorov-quotient-r0.md). Like $X$, the quotient [is compact](kolmogorov-quotient-compact.md), [is completely normal](kolmogorov-quotient-completely-normal.md) and [is sequential](kolmogorov-quotient-sequential.md).

Completely normal spaces are [normal](completely-normal-implies-normal.md), and a normal T₁ space is Hausdorff. So $X_0$ is a compact Hausdorff completely normal sequential space, hence [Fréchet–Urysohn](compact-t2-completely-normal-sequential-implies-frechet-urysohn.md). Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-frechet-urysohn.md). $\blacksquare$
