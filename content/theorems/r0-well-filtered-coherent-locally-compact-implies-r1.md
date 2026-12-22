---
name: Locally compact coherent well-filtered R₀ spaces are R₁
kind: implication
hypotheses: [r0, well-filtered, coherent, locally-compact]
conclusion: r1
status: lean
lean: TopologyByExample.QuotientCoherence.of_wellFiltered
---
## Statement

Every [locally compact](../properties/locally-compact.md),
[coherent](../properties/coherent.md), [well-filtered](../properties/well-filtered.md)
[$R_0$](../properties/r0.md) space is [$R_1$](../properties/r1.md).

## Proof

Let $Q$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
of such a space $X$. Since $X$ is $R_0$, the quotient is
[$T_1$](kolmogorov-quotient-r0.md). The quotient also inherits
[local compactness](kolmogorov-quotient-locally-compact.md),
[coherence](kolmogorov-quotient-coherent.md) and
[well-filteredness](kolmogorov-quotient-well-filtered.md).
It is therefore [Hausdorff](t1-well-filtered-coherent-locally-compact-implies-t2.md).
Pulling back disjoint open neighbourhoods of distinct points of $Q$
separates any two distinguishable points of $X$, so
[$X$ is $R_1$](kolmogorov-quotient-r1.md). $\blacksquare$
