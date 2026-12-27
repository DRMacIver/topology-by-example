---
name: "An infinite discrete subspace in a countable power"
kind: transfer
operator: countable-power
clauses:
  - [~result.no-infinite-discrete-subspace, arg1.indiscrete]
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.indiscrete_of_power
lean_proof: "fun _ ↦ TopologyByExample.NoInfiniteDiscreteSubspace.indiscrete_of_power (ι := ℕ)"
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md),
then $X$ is [indiscrete](../properties/indiscrete.md).

## Proof

Otherwise [the coordinates index a discrete subspace](discrete-coordinates-in-a-power.md)
of cardinality $\aleph_0$. $\blacksquare$
