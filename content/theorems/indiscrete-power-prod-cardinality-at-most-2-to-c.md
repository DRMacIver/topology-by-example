---
name: "Power-continuum indiscrete product has cardinality <= 2^c iff the space does"
kind: transfer
operator: indiscrete-power-prod
rule: iff-all
property: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.IndiscretePowerProd.card_le_two_pow_continuum_iff
---
## Statement

The [power-continuum indiscrete product](../operators/indiscrete-power-prod.md) $X \times I_{2^{\mathfrak{c}}}$ has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ does.

## Proof

For a nonempty space $X$, combining $X$ with a set of size $2^{\mathfrak{c}}$ yields cardinality $\max(|X|, 2^{\mathfrak{c}})$, which is at most $2^{\mathfrak{c}}$ if and only if $|X| \le 2^{\mathfrak{c}}$. $\blacksquare$
