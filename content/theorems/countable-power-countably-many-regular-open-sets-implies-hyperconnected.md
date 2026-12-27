---
name: "Finite cellularity in a countable power"
kind: transfer
operator: countable-power
clauses:
  - [~result.countably-many-regular-open-sets, arg1.hyperconnected]
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.hyperconnected_of_power
lean_proof: "fun _ ↦ TopologyByExample.CountablyManyRegularOpenSets.hyperconnected_of_power (ι := ℕ)"
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has [countably many regular open sets](../properties/countably-many-regular-open-sets.md),
then $X$ is [hyperconnected](../properties/hyperconnected.md).

## Proof

Suppose $U$ and $V$ are disjoint nonempty open sets in $X$. For
each $n$ take the cylinder of points whose first $n$ coordinates lie
in $U$ and whose next coordinate lies in $V$. These are pairwise
disjoint nonempty open sets, contradicting
[finite cellularity](finite-regular-open-algebra.md). $\blacksquare$
