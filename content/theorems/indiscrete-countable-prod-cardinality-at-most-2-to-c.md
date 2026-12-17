---
name: 'Countable indiscrete product preserves and reflects Cardinality at most $2^{\mathfrak{c}}$'
kind: transfer
operator: indiscrete-countable-prod
rule: iff-all
property: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.IndiscreteCountableProd.card_le_two_pow_continuum_iff
---
## Statement

The [countable indiscrete product](../operators/indiscrete-countable-prod.md) $X \times I_{\aleph_0}$ has the property [Cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ does.

## Proof

For every nonempty space $X$, combining $X$ with a countably infinite factor does not change whether the cardinality is countable, strictly below $\mathfrak{c}$, equal to $\mathfrak{c}$, or at most $2^{\mathfrak{c}}$. $\blacksquare$
