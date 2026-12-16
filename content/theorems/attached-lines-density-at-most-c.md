---
name: 'Density bounds the number of attached lines'
kind: transfer
operator: attached-lines
clauses:
  - [~result.density-at-most-c, arg1.cardinality-at-most-c]
status: lean
lean: TopologyByExample.AttachedLines.smallDensity
---
## Statement

If the space with [attached lines](../operators/attached-lines.md) $L(X)$
has [density at most $\mathfrak c$](../properties/density-at-most-c.md),
then $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

A dense set must meet each nonempty open set
$\{x\}\times(\mathbb R\setminus\{0\})$, so its projection onto $X$
is surjective. $\blacksquare$
