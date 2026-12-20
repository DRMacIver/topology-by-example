---
name: Finitely many orbits pass to a cofinite-point extension
kind: transfer
operator: cofinite-point
clauses:
  - [~arg1.finitely-many-orbits, result.finitely-many-orbits]
status: lean
lean: TopologyByExample.CofinitePoint.finite_transversal
---
## Statement

If $X$ has [finitely many orbits](../properties/finitely-many-orbits.md),
so does its [cofinite-point extension](../operators/cofinite-point.md).

## Proof

Choose a finite set meeting every orbit in $X$. Every homeomorphism of
$X$ extends by fixing the new point, since it preserves open traces on
$X$ and finiteness of complements. Thus adjoining the new point to this
finite set gives a set meeting every orbit of the extension. $\blacksquare$
