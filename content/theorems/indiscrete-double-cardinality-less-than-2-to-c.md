---
name: "The indiscrete double and cardinality less than $2^{\\mathfrak{c}}$"
kind: transfer
operator: indiscrete-double
rule: iff-all
property: cardinality-less-than-2-to-c
status: lean
lean: TopologyByExample.IndiscreteProducts.double_ltPowerContinuum
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X\times I_2$ has [cardinality less than $2^{\mathfrak{c}}$](../properties/cardinality-less-than-2-to-c.md) if and only if $X$ does.

## Proof

We have $|X\times I_2|=|X|\cdot 2$. The factor $2$ is not zero and is smaller than the infinite cardinal $2^{\mathfrak{c}}$, and for such a factor $\kappa$ one has $\lambda\cdot\kappa < 2^{\mathfrak{c}}$ exactly when $\lambda < 2^{\mathfrak{c}}$. $\blacksquare$
