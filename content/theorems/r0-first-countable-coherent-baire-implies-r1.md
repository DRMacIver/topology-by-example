---
name: First countable coherent Baire R₀ spaces are R₁
kind: implication
hypotheses: [r0, first-countable, coherent, baire]
conclusion: r1
status: lean
lean: TopologyByExample.QuotientCoherence.of_baire
---
## Statement

Every [first countable](../properties/first-countable.md),
[coherent](../properties/coherent.md) [Baire](../properties/baire.md)
[$R_0$](../properties/r0.md) space is [$R_1$](../properties/r1.md).

## Proof

Take the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of
the space. This quotient is [$T_1$](kolmogorov-quotient-r0.md) by the
$R_0$ hypothesis. It is also
[first countable](kolmogorov-quotient-first-countable.md),
[coherent](kolmogorov-quotient-coherent.md) and
[Baire](kolmogorov-quotient-baire.md). These conditions make the
quotient [Hausdorff](t1-first-countable-coherent-baire-implies-t2.md),
which is [equivalent to $R_1$ for the original space](kolmogorov-quotient-r1.md).
$\blacksquare$
