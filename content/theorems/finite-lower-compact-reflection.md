---
name: Compactness reflected by the finite lower Vietoris hyperspace
kind: transfer
operator: finite-lower
clauses:
  - [~result.compact, arg1.compact]
status: lean
lean: TopologyByExample.FiniteLower.compactSpace_of_finiteLower
lean_proof: 'fun h ↦ @TopologyByExample.FiniteLower.compactSpace_of_finiteLower X _ h'
---
## Statement

If the [finite lower Vietoris hyperspace](../operators/finite-lower.md)
of $X$ is compact then $X$ is compact.

## Proof

For any open cover $\mathcal U$ of $X$ the hits $H(U)$ with $U\in\mathcal U$
cover the hyperspace. Choose a finite subcover. It covers every singleton,
so the corresponding members of $\mathcal U$ cover $X$. $\blacksquare$
