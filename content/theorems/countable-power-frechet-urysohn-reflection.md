---
name: The Fréchet–Urysohn property reflected by countable powers
kind: transfer
operator: countable-power
clauses:
- - ~result.frechet-urysohn
  - arg1.frechet-urysohn
status: lean
lean: TopologyByExample.Factors.Power.frechet
lean_proof: fun _ ↦ TopologyByExample.Factors.Power.frechet
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md), then $X$ is Fréchet–Urysohn.

## Proof

Use the [embedding by constant sequences](countable-power-diagonal-embedding.md) to identify $X$ with a subspace of $X^{\mathbb N}$. A sequence in a subset of the copy converging to a point of that copy in the product also converges there in the subspace. Since closure in a subspace is the trace of ambient closure, such sequences witness every required closure point. $\blacksquare$
