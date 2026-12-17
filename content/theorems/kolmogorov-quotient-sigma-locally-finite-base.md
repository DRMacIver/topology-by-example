---
name: A Kolmogorov quotient has a σ-locally finite base iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: sigma-locally-finite-base
status: lean
lean: TopologyByExample.KolmogorovQuotient.sigmaLocallyFiniteBase_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [has a σ-locally finite base](../properties/sigma-locally-finite-base.md) if and only if $X$ does.

## Proof

Because $q$ is an open inducing surjection, topological bases and locally finite families of open sets correspond bijectively under $q$ and $q^{-1}$. $\blacksquare$
