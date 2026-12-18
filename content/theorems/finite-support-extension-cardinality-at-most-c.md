---
name: Finite support extensions preserve the continuum bound
kind: transfer
operator: finite-support-extension
clauses:
  - [~arg1.cardinality-at-most-c, result.cardinality-at-most-c]
status: lean
lean: TopologyByExample.FiniteSupportExtension.continuum_bound
---
## Statement

If $X$ has [cardinality at most continuum](../properties/cardinality-at-most-c.md),
so does its [finite support extension](../operators/finite-support-extension.md).

## Proof

Every finite subset of $X$ is the range of a finite list of elements
of $X$. There are at most $\mathfrak c$ such lists. Adjoining one
vertex for each finite subset therefore preserves the bound.
$\blacksquare$
