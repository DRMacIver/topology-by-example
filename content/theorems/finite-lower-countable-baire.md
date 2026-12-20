---
name: Countable T₁ spaces with a Baire finite lower Vietoris hyperspace
kind: transfer
operator: finite-lower
clauses:
  - [~arg1.t1, ~arg1.countable, ~result.baire, arg1.finite]
status: lean
lean: TopologyByExample.FiniteLower.not_baireSpace
lean_proof: >-
  fun h c b ↦ not_infinite_iff_finite.mp
    (fun i ↦ @TopologyByExample.FiniteLower.not_baireSpace X _ h c i b)
---
## Statement

If $X$ is countable and $T_1$ and its
[finite lower Vietoris hyperspace](../operators/finite-lower.md)
is [Baire](../properties/baire.md), then $X$ is finite.

## Proof

Suppose $X$ is infinite. For each nonempty finite $A\subseteq X$ the
open family $H(X\setminus A)$ is nonempty. It is dense by
[hyperconnectedness](finite-lower-hyperconnected.md).
There are only [countably many](finite-lower-countable.md) such families,
but no point $A$ belongs to the family indexed by itself.
Their intersection is empty in a nonempty space, contradicting the
Baire property. $\blacksquare$
