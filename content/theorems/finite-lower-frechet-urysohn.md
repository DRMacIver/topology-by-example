---
name: Finite lower Vietoris hyperspaces reflect the Fréchet–Urysohn property
kind: transfer
operator: finite-lower
clauses:
  - [~result.frechet-urysohn, arg1.frechet-urysohn]
status: lean
lean: TopologyByExample.FiniteLower.frechet_of_extension
lean_proof: 'fun h ↦ @TopologyByExample.FiniteLower.frechet_of_extension X _ h'
---
## Statement

If the [finite lower Vietoris hyperspace](../operators/finite-lower.md)
of $X$ is Fréchet–Urysohn then so is $X$.

## Proof

The singleton map $x\mapsto\{x\}$ is an embedding. It is injective,
and the preimages of the subbasic open sets $H(U)$ are precisely the
open sets $U$ of $X$. The Fréchet–Urysohn property passes to subspaces.
$\blacksquare$
