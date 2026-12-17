---
name: A single-point indiscrete blow-up has cardinality at most $2^{\mathfrak{c}}$ iff the space is
kind: transfer
operator: single-point-blowup
rule: iff-all
property: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.SinglePointBlowUp.card_le_two_pow_continuum_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ [has cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ does.

## Proof

Adjoining at most one point leaves the inequality $|X| \le 2^{\mathfrak{c}}$ unchanged. $\blacksquare$
