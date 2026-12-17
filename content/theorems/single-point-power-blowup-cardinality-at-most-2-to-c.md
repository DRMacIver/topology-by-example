---
name: "Power-continuum single-point indiscrete blow-up has cardinality <= 2^c iff the space does"
kind: transfer
operator: single-point-power-blowup
rule: iff-all
property: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.SinglePointPowerBlowUp.card_le_two_pow_continuum_iff
---
## Statement

The [power-continuum single-point indiscrete blow-up](../operators/single-point-power-blowup.md) $\operatorname{BlowUp}_1^{2^{\mathfrak{c}}}(X)$ has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ does.

## Proof

For a nonempty space $X$, combining $X$ with a set of size $2^{\mathfrak{c}}$ yields cardinality $\max(|X|, 2^{\mathfrak{c}})$, which is at most $2^{\mathfrak{c}}$ if and only if $|X| \le 2^{\mathfrak{c}}$. $\blacksquare$
