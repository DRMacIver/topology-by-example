---
name: 'Prime filters of open sets reflect finite covering dimension on compact Hausdorff spaces'
kind: transfer
operator: prime-open-filters
clauses:
  - [~arg1.compact, ~arg1.t2, ~result.finite-dimensional, arg1.finite-dimensional]
lean_proof: "@TopologyByExample.OpenSpectrum.finiteDimensional X _"
status: lean
lean: TopologyByExample.OpenSpectrum.finiteDimensional
---
## Statement

Let $X$ be a compact Hausdorff space. If the
[space of prime filters of its open sets](../operators/prime-open-filters.md)
[is finite-dimensional](../properties/finite-dimensional.md), then $X$ is finite-dimensional.

## Proof

The space $X$ is a [retract](prime-open-filters-retraction.md)
of this spectrum, and [finite covering dimension passes to retracts](retract-covering-dimension.md). $\blacksquare$
