---
name: Cofinite-point extensions preserve finite dimensionality
kind: transfer
operator: cofinite-point
rule: all-implies
property: finite-dimensional
status: lean
lean: TopologyByExample.CofinitePoint.finiteDimensional
---
## Statement

If $X$ is [finite-dimensional](../properties/finite-dimensional.md), so is
its [cofinite-point extension](../operators/cofinite-point.md) $E(X)$.

## Proof

Suppose $X$ has covering dimension at most $n$. Restrict a finite open cover
to the open subspace $X$ and shrink there to multiplicity at most $n+1$.
Restore one original cover member containing the added point, keeping the
other shrunk sets. The resulting open shrinking covers $E(X)$ and has
multiplicity at most $n+2$. $\blacksquare$
