---
name: σ-local compactness on the subspace of singletons
kind: transfer
operator: finite-lower
clauses:
  - [~arg1.t2, ~result.sigma-locally-compact, arg1.sigma-locally-compact]
status: lean
lean: TopologyByExample.FiniteLower.sigmaLocallyCompact_of_extension
lean_proof: 'fun h k ↦ @TopologyByExample.FiniteLower.sigmaLocallyCompact_of_extension X _ h k'
---
## Statement

Suppose $X$ is [Hausdorff](../properties/t2.md). If its
[finite lower Vietoris hyperspace](../operators/finite-lower.md) is
[σ-locally compact](../properties/sigma-locally-compact.md), then so is $X$.

## Proof

The singletons form a [closed copy of $X$](finite-lower-weakly-locally-compact.md)
and inherit weak local compactness. Intersecting a countable compact
cover of the hyperspace with this closed copy also gives a countable
compact cover of $X$. $\blacksquare$
