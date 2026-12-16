---
name: Cofinite spaces are strongly locally homogeneous
kind: implication
hypotheses: [has-cofinite-topology]
conclusion: strongly-locally-homogeneous
status: lean
lean: TopologyByExample.HasCofiniteTopology.stronglyLocal
---
## Statement

Every space with the [cofinite topology](../properties/has-cofinite-topology.md)
is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

For $a,b$ in an open set $U$, the permutation interchanging $a$ and $b$
and fixing every other point is a homeomorphism, since it preserves finiteness
of complements. It fixes the complement of $U$ pointwise, so all open sets
may be used as basic neighbourhoods. $\blacksquare$
