---
name: Point stabilizers of an indiscrete double
kind: transfer
operator: indiscrete-double
clauses:
  - [result.nontrivial-point-stabilizers]
conditions: [arg1.nontrivial]
status: lean
lean: TopologyByExample.IndiscreteDouble.stabilizers
---
## Statement

If $X$ has at least two points, its
[indiscrete double](../operators/indiscrete-double.md) has
[nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

For a point over $x$, choose $y\ne x$. Interchanging the two points
over $y$ and fixing all other points preserves every open set.
It is a nonidentity homeomorphism fixing the prescribed point.
$\blacksquare$
