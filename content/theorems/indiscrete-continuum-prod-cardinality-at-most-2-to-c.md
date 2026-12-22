---
name: "Continuum indiscrete product has cardinality <= 2^c iff the space does"
kind: transfer
operator: indiscrete-continuum-prod
rule: iff-all
property: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.IndiscreteContinuumProd.card_le_two_pow_continuum_iff
---
## Statement

The [continuum indiscrete product](../operators/indiscrete-continuum-prod.md) $X \times I_{\mathfrak{c}}$ has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ does.

## Proof

Since $\mathfrak{c} < 2^{\mathfrak{c}}$, combining a nonempty space $X$ with a set of size $\mathfrak{c}$ preserves and reflects having cardinality at most $2^{\mathfrak{c}}$. $\blacksquare$
