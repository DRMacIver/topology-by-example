---
name: 'A cardinality bound for the base of a space with attached lines'
kind: transfer
operator: attached-lines
clauses:
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.AttachedLines.cardinal
---
## Statement

If the space with [attached lines](../operators/attached-lines.md) $L(X)$
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md),
then $X$ has the same bound.

## Proof

The zero section embeds $X$ in $L(X)$. $\blacksquare$
