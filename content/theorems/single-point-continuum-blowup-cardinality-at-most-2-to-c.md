---
name: "Continuum single-point indiscrete blow-up has cardinality <= 2^c iff the space does"
kind: transfer
operator: single-point-continuum-blowup
rule: iff-all
property: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.SinglePointContinuumBlowUp.card_le_two_pow_continuum_iff
---
## Statement

The [continuum single-point indiscrete blow-up](../operators/single-point-continuum-blowup.md) $\operatorname{BlowUp}_1^{\mathfrak{c}}(X)$ has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ does.

## Proof

Since $\mathfrak{c} < 2^{\mathfrak{c}}$, combining a nonempty space $X$ with a set of size $\mathfrak{c}$ preserves and reflects having cardinality at most $2^{\mathfrak{c}}$. $\blacksquare$
