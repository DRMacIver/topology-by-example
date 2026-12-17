---
name: Bernstein bouquets are metrizable
kind: transfer
operator: bernstein-bouquet
clauses: [[result.metrizable]]
status: lean
lean: instance
---
## Statement

Every [Bernstein bouquet](../operators/bernstein-bouquet.md) is
[metrizable](../properties/metrizable.md).

## Proof

Two functions in the bouquet can differ at no more than two coordinates,
so the supremum defining $D$ is finite. It is zero exactly when the
functions coincide. Symmetry and the triangle inequality follow from
the corresponding facts at each coordinate. Thus $D$ is a metric, and
each branch map $e_i$ is an isometry since the functions on that branch
can differ only at $i$. Each evaluation $f\mapsto f(i)$ is continuous,
as the definition of $D$ gives $d(f(i),g(i))\le D(f,g)$. $\blacksquare$
