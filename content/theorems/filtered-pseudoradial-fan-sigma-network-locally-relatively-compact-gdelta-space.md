---
name: 'The $G_\delta$ property via compact neighbourhood closures on the Kolmogorov quotient'
kind: implication
hypotheses: [r0, coherent, well-filtered, pseudoradial, countable-fan-tightness, sigma-locally-finite-network, locally-relatively-compact]
conclusion: gdelta-space
status: lean
lean: TopologyByExample.KolmogorovQuotient.gdelta_compact
lean_proof: >-
  @TopologyByExample.KolmogorovQuotient.gdelta_compact X t h1 h2 h3 h4 h5 h6 h7
---
## Statement

Let $X$ be [R₀](../properties/r0.md), [coherent](../properties/coherent.md),
[well-filtered](../properties/well-filtered.md), [pseudoradial](../properties/pseudoradial.md)
and [locally relatively compact](../properties/locally-relatively-compact.md).
If $X$ has [countable fan tightness](../properties/countable-fan-tightness.md)
and a [σ-locally finite network](../properties/sigma-locally-finite-network.md),
it is a [$G_\delta$ space](../properties/gdelta-space.md).

## Proof

The Kolmogorov quotient is [T₁](kolmogorov-quotient-r0.md),
[coherent](kolmogorov-quotient-coherent.md) and
[well-filtered](kolmogorov-quotient-well-filtered.md).
It is therefore [$k_2$-Hausdorff](t1-coherent-well-filtered-implies-k2-hausdorff.md)
and has [unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md).
It inherits [pseudoradiality](kolmogorov-quotient-pseudoradial.md),
[countable fan tightness](kolmogorov-quotient-countable-fan-tightness.md),
[a σ-locally finite network](kolmogorov-quotient-sigma-locally-finite-network.md)
and [local relative compactness](kolmogorov-quotient-locally-relatively-compact.md).
Thus the [unique limit case](pseudoradial-us-fan-sigma-network-compact-closures-gdelta-space.md)
applies, and the conclusion [lifts](kolmogorov-quotient-gdelta-space.md).
$\blacksquare$
