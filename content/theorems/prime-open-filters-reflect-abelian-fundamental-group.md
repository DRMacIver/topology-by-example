---
name: 'Prime filters of open sets reflect abelian fundamental groups on compact Hausdorff spaces'
kind: transfer
operator: prime-open-filters
clauses:
  - [~arg1.compact, ~arg1.t2, ~result.abelian-fundamental-group, arg1.abelian-fundamental-group]
lean_proof: "@TopologyByExample.OpenSpectrum.abelian X _"
status: lean
lean: TopologyByExample.OpenSpectrum.abelian
---
## Statement

Let $X$ be a compact Hausdorff space. If the
[space of prime filters of its open sets](../operators/prime-open-filters.md)
[has abelian fundamental groups](../properties/abelian-fundamental-group.md), then $X$ has abelian fundamental groups.

## Proof

The space $X$ is a [retract](prime-open-filters-retraction.md)
of this spectrum, and [abelian fundamental groups pass to retracts](retract-abelian-fundamental-group.md). $\blacksquare$
