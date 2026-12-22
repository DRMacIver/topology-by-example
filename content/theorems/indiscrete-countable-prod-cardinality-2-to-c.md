---
name: "The countable indiscrete product and cardinality $2^{\\mathfrak{c}}$"
kind: transfer
operator: indiscrete-countable-prod
rule: iff-all
property: cardinality-2-to-c
status: lean
lean: TopologyByExample.IndiscreteProducts.countable_powerContinuum
---
## Statement

The [countable indiscrete product](../operators/indiscrete-countable-prod.md) $X\times I_{\aleph_0}$ has [cardinality $2^{\mathfrak{c}}$](../properties/cardinality-2-to-c.md) if and only if $X$ does.

## Proof

We have $|X\times I_{\aleph_0}|=|X|\cdot \aleph_0$. The factor $\aleph_0$ is not zero and is smaller than the infinite cardinal $2^{\mathfrak{c}}$, and for such a factor $\kappa$ one has $\lambda\cdot\kappa = 2^{\mathfrak{c}}$ exactly when $\lambda = 2^{\mathfrak{c}}$. $\blacksquare$
