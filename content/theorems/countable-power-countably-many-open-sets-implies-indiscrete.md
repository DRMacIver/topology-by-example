---
name: "Countable topology on a countable power"
kind: transfer
operator: countable-power
clauses:
  - [~result.countably-many-open-sets, arg1.indiscrete]
status: lean
lean: TopologyByExample.CountablyManyOpenSets.indiscrete_of_power
lean_proof: "fun _ ↦ TopologyByExample.CountablyManyOpenSets.indiscrete_of_power (ι := ℕ)"
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has [countably many open sets](../properties/countably-many-open-sets.md),
then $X$ is [indiscrete](../properties/indiscrete.md).

## Proof

Otherwise the power contains a [countably infinite discrete
subspace](discrete-coordinates-in-a-power.md). Each subset of it is the
trace of an open set, giving uncountably many open sets. $\blacksquare$
