---
name: 'Prime filters of open sets reflect strong zero-dimensionality on compact Hausdorff spaces'
kind: transfer
operator: prime-open-filters
clauses:
  - [~arg1.compact, ~arg1.t2, ~result.strongly-zero-dimensional, arg1.strongly-zero-dimensional]
lean_proof: "@TopologyByExample.OpenSpectrum.stronglyZero X _"
status: lean
lean: TopologyByExample.OpenSpectrum.stronglyZero
---
## Statement

Let $X$ be a compact Hausdorff space. If the
[space of prime filters of its open sets](../operators/prime-open-filters.md)
[is strongly zero-dimensional](../properties/strongly-zero-dimensional.md), then $X$ is strongly zero-dimensional.

## Proof

The space $X$ is a [retract](prime-open-filters-retraction.md)
of this spectrum, and [strong zero-dimensionality passes to retracts](retract-strongly-zero-dimensional.md). $\blacksquare$
