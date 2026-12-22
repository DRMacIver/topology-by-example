---
name: "Countable indiscrete product preserves and reflects Countable"
kind: transfer
operator: indiscrete-countable-prod
rule: iff-all
property: countable
status: lean
lean: TopologyByExample.IndiscreteCountableProd.countable_iff
---
## Statement

The [countable indiscrete product](../operators/indiscrete-countable-prod.md) $X \times I_{\aleph_0}$ has the property [Countable](../properties/countable.md) if and only if $X$ does.

## Proof

For every nonempty space $X$, combining $X$ with a countably infinite factor does not change whether the cardinality is countable, strictly below $\mathfrak{c}$, equal to $\mathfrak{c}$, or at most $2^{\mathfrak{c}}$. $\blacksquare$
