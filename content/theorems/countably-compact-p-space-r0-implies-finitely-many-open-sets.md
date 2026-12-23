---
name: Countably compact R₀ P-spaces have finitely many open sets
kind: implication
hypotheses: [countably-compact, p-space, r0]
conclusion: finitely-many-open-sets
status: lean
lean: TopologyByExample.QuotientImplications.finiteOpens_of_countablyCompact_pSpace
---
## Statement

Every [countably compact](../properties/countably-compact.md) [R₀](../properties/r0.md) [P-space](../properties/p-space.md) has [finitely many open sets](../properties/finitely-many-open-sets.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₀, [the space $X_0$ is T₁](kolmogorov-quotient-r0.md). Like $X$, the quotient [is countably compact](kolmogorov-quotient-countably-compact.md) and [is a P-space](kolmogorov-quotient-p-space.md).

A T₁ P-space [is anticompact](p-space-t1-implies-anticompact.md), a countably compact P-space is [sequentially compact](countably-compact-p-space-implies-sequentially-compact.md), and an anticompact sequentially compact space [is finite](anticompact-sequentially-compact-implies-finite.md). So $X_0$ is finite and has finitely many open sets. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-finitely-many-open-sets.md). $\blacksquare$
