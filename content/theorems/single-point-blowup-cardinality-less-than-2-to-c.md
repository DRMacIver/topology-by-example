---
name: "The single-point indiscrete blow-up and cardinality less than $2^{\\mathfrak{c}}$"
kind: transfer
operator: single-point-blowup
rule: iff-all
property: cardinality-less-than-2-to-c
status: lean
lean: TopologyByExample.IndiscreteProducts.blowOne_ltPowerContinuum
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\hat X$ has [cardinality less than $2^{\mathfrak{c}}$](../properties/cardinality-less-than-2-to-c.md) if and only if $X$ does.

## Proof

If $X$ is empty so is $\hat X$. Otherwise $|\hat X|=|X|+1$. The summand $1$ is smaller than the infinite cardinal $2^{\mathfrak{c}}$, and for such a summand $\kappa$ one has $\lambda+\kappa < 2^{\mathfrak{c}}$ exactly when $\lambda < 2^{\mathfrak{c}}$. $\blacksquare$
