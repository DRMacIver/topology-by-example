---
name: One-point compactification preserves and reflects cardinality at most continuum
kind: transfer
operator: one-point-compactification
rule: iff-all
property: cardinality-at-most-c
status: lean
lean: TopologyByExample.CompactHausdorff.onePoint_cardinalityAtMostContinuum_iff
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md) $\alpha(X)$ has [cardinality at most continuum](../properties/cardinality-at-most-c.md) if and only if $X$ does.

## Proof

Adjoining one point to a set changes its cardinality by at most $1$, which does not affect whether its cardinality is at most $\mathfrak{c}$. $\blacksquare$
