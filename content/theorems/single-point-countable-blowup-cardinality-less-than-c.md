---
name: 'Countable single-point indiscrete blow-up preserves and reflects Cardinality less than $\mathfrak{c}$'
kind: transfer
operator: single-point-countable-blowup
rule: iff-all
property: cardinality-less-than-c
status: lean
lean: TopologyByExample.SinglePointCountableBlowUp.card_lt_continuum_iff
---
## Statement

The [countable single-point indiscrete blow-up](../operators/single-point-countable-blowup.md) $\operatorname{BlowUp}_1^{\aleph_0}(X)$ has the property [Cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md) if and only if $X$ does.

## Proof

For every nonempty space $X$, combining $X$ with a countably infinite factor does not change whether the cardinality is countable, strictly below $\mathfrak{c}$, equal to $\mathfrak{c}$, or at most $2^{\mathfrak{c}}$. $\blacksquare$
