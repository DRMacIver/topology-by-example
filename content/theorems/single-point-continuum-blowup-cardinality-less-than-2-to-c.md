---
name: "The continuum single-point blow-up and cardinality less than $2^{\\mathfrak{c}}$"
kind: transfer
operator: single-point-continuum-blowup
rule: iff-all
property: cardinality-less-than-2-to-c
status: lean
lean: TopologyByExample.IndiscreteProducts.blowContinuum_ltPowerContinuum
---
## Statement

The [continuum single-point blow-up](../operators/single-point-continuum-blowup.md) $\hat X$ has [cardinality less than $2^{\mathfrak{c}}$](../properties/cardinality-less-than-2-to-c.md) if and only if $X$ does.

## Proof

If $X$ is empty so is $\hat X$. Otherwise $|\hat X|=|X|+\mathfrak{c}$. The summand $\mathfrak{c}$ is smaller than the infinite cardinal $2^{\mathfrak{c}}$, and for such a summand $\kappa$ one has $\lambda+\kappa < 2^{\mathfrak{c}}$ exactly when $\lambda < 2^{\mathfrak{c}}$. $\blacksquare$
