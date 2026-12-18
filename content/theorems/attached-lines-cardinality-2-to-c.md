---
name: 'Attaching lines preserves cardinality two to the continuum'
kind: transfer
operator: attached-lines
clauses:
  - [~arg1.cardinality-2-to-c, result.cardinality-2-to-c]
status: lean
lean: TopologyByExample.AttachedLines.cardinalEq
---
## Statement

If $X$ has [cardinality $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md),
then so does the space with [attached lines](../operators/attached-lines.md) $L(X)$.

## Proof

The underlying set is $X\times\mathbb R$ and
$2^{\mathfrak c}\cdot\mathfrak c=2^{\mathfrak c}$. $\blacksquare$
