---
name: "The continuum indiscrete product and cardinality less than $2^{\\mathfrak{c}}$"
kind: transfer
operator: indiscrete-continuum-prod
rule: iff-all
property: cardinality-less-than-2-to-c
status: lean
lean: TopologyByExample.IndiscreteProducts.continuum_ltPowerContinuum
---
## Statement

The [continuum indiscrete product](../operators/indiscrete-continuum-prod.md) $X\times I_{\mathfrak{c}}$ has [cardinality less than $2^{\mathfrak{c}}$](../properties/cardinality-less-than-2-to-c.md) if and only if $X$ does.

## Proof

We have $|X\times I_{\mathfrak{c}}|=|X|\cdot \mathfrak{c}$. The factor $\mathfrak{c}$ is not zero and is smaller than the infinite cardinal $2^{\mathfrak{c}}$, and for such a factor $\kappa$ one has $\lambda\cdot\kappa < 2^{\mathfrak{c}}$ exactly when $\lambda < 2^{\mathfrak{c}}$. $\blacksquare$
