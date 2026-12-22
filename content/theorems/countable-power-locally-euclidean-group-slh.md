---
name: Strong local homogeneity of countable powers of locally Euclidean groups
kind: transfer
operator: countable-power
clauses:
  - [~arg1.admits-topological-group-structure, ~arg1.path-connected, ~arg1.locally-euclidean, result.strongly-locally-homogeneous]
status: lean
lean: TopologyByExample.GroupPowerCharts.slh
lean_proof: "TopologyByExample.GroupPowerCharts.slh (ι := ℕ)"
---
## Statement

If $X$ is [path connected](../properties/path-connected.md),
[locally Euclidean](../properties/locally-euclidean.md) and
[admits a topological group structure](../properties/admits-topological-group-structure.md),
then its [countable power](../operators/countable-power.md) is
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

Apply the [result for arbitrary powers](group-powers-strongly-locally-homogeneous.md)
with the natural numbers as index set. $\blacksquare$
