---
name: 'Prime filters of open sets reflect semilocal simple connectivity on compact Hausdorff spaces'
kind: transfer
operator: prime-open-filters
clauses:
  - [~arg1.compact, ~arg1.t2, ~result.semilocally-simply-connected, arg1.semilocally-simply-connected]
lean_proof: "@TopologyByExample.OpenSpectrum.semi X _"
status: lean
lean: TopologyByExample.OpenSpectrum.semi
---
## Statement

Let $X$ be a compact Hausdorff space. If the
[space of prime filters of its open sets](../operators/prime-open-filters.md)
[is semilocally simply connected](../properties/semilocally-simply-connected.md), then $X$ is semilocally simply connected.

## Proof

The space $X$ is a [retract](prime-open-filters-retraction.md)
of this spectrum, and [semilocal simple connectivity passes to retracts](retract-semilocally-simply-connected.md). $\blacksquare$
