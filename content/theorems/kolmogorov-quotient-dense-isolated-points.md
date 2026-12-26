---
name: 'Dense isolated points pass to the Kolmogorov quotient'
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.dense-isolated-points, result.dense-isolated-points]
status: lean
lean: TopologyByExample.DenseIsolatedPoints.kolmogorov
---
## Statement

If $X$ has [dense isolated points](../properties/dense-isolated-points.md),
so does its [Kolmogorov quotient](../operators/kolmogorov-quotient.md).

## Proof

The quotient map is continuous and onto, so it takes dense sets to
dense sets. It is also open, since each open set is a union of
indistinguishability classes. Thus it takes open singletons to open
singletons. $\blacksquare$
