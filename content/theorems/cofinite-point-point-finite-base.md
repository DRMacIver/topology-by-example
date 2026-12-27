---
name: "A point-finite base in the cofinite-point extension"
kind: transfer
operator: cofinite-point
clauses:
  - [~arg1.t0, ~result.point-finite-base, arg1.finite]
status: lean
lean: TopologyByExample.CofinitePoint.finite_of_pointFinite
lean_proof: "fun _ h ↦ TopologyByExample.CofinitePoint.finite_of_pointFinite h"
---
## Statement

If the [cofinite-point extension](../operators/cofinite-point.md)
of a [$T_0$ space](../properties/t0.md) $X$ has a
[point-finite base](../properties/point-finite-base.md), then $X$ is
[finite](../properties/finite.md).

## Proof

The [restricted base](cofinite-point-base-conditions.md) is point-finite.
Thus each point of $X$ has [finite closure](point-finite-base-finite-closures.md)
in $X$. Its complement in the extension is an open neighbourhood of
the added point. The [least open neighbourhood](point-finite-base-implies-alexandrov.md)
of that point must therefore be its singleton, which has finite complement. $\blacksquare$
