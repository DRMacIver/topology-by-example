---
name: A single-point indiscrete blow-up has cardinality less than $\mathfrak{c}$ iff the space is
kind: transfer
operator: single-point-blowup
rule: iff-all
property: cardinality-less-than-c
status: lean
lean: TopologyByExample.SinglePointBlowUp.card_lt_continuum_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ [has cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md) if and only if $X$ does.

## Proof

Adjoining at most one point leaves the inequality $|X| < \mathfrak{c}$ unchanged. $\blacksquare$
