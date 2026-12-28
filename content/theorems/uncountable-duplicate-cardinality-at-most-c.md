---
name: Duplicates with uncountable fibres and cardinality at most $\mathfrak c$
kind: transfer
operator: uncountable-duplicate
rule: iff-all
property: cardinality-at-most-c
status: lean
lean: TopologyByExample.UncountableDuplicate.leContinuum_iff
---
## Statement

The [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
of $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md)
if and only if $X$ does.

## Proof

The original points form a copy of $X$. The leaves are indexed by
$X\times\mathbb R$. If $|X|\le\mathfrak c$, their union has cardinality
at most $\mathfrak c+\mathfrak c\cdot\mathfrak c=\mathfrak c$. $\blacksquare$
