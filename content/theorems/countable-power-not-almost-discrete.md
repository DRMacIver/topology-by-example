---
name: Countable powers of nontrivial spaces are not almost discrete
kind: transfer
operator: countable-power
conditions: [arg1.nontrivial]
clauses:
  - [~result.almost-discrete]
status: lean
lean: TopologyByExample.GapTransfers.not_almostDiscreteSpace_power
lean_proof: "TopologyByExample.GapTransfers.not_almostDiscreteSpace_power"
---
## Statement

If $X$ has at least two points, then its [countable power](../operators/countable-power.md) $X^{\mathbb{N}}$ is not [almost discrete](../properties/almost-discrete.md).

## Proof

Every basic open neighbourhood in $X^{\mathbb{N}}$ constrains only finitely many coordinates, so no singleton is open. $\blacksquare$
