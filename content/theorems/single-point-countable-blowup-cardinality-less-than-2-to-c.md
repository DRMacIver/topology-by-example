---
name: "The countable single-point blow-up and cardinality less than $2^{\\mathfrak{c}}$"
kind: transfer
operator: single-point-countable-blowup
rule: iff-all
property: cardinality-less-than-2-to-c
status: lean
lean: TopologyByExample.IndiscreteProducts.blowCountable_ltPowerContinuum
---
## Statement

The [countable single-point blow-up](../operators/single-point-countable-blowup.md) $\hat X$ has [cardinality less than $2^{\mathfrak{c}}$](../properties/cardinality-less-than-2-to-c.md) if and only if $X$ does.

## Proof

If $X$ is empty so is $\hat X$. Otherwise $|\hat X|=|X|+\aleph_0$. The summand $\aleph_0$ is smaller than the infinite cardinal $2^{\mathfrak{c}}$, and for such a summand $\kappa$ one has $\lambda+\kappa < 2^{\mathfrak{c}}$ exactly when $\lambda < 2^{\mathfrak{c}}$. $\blacksquare$
