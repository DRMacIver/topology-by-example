---
name: Open extensions and cardinality at most $2^{\mathfrak{c}}$
kind: transfer
operator: open-extension
rule: iff-all
property: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.GapTransfers.cardinalityAtMostTwoToContinuum_openExtension_iff
---
## Statement

The [open extension](../operators/open-extension.md) of $X$ has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ does.

## Proof

Adjoining a single point changes the cardinality by $1$, which does not affect whether it is at most $2^{\mathfrak{c}}$. $\blacksquare$
