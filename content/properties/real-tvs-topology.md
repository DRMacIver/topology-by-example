---
name: Has a real TVS topology
aliases: [real topological vector space]
role: secondary
counted: false
cross_ids:
  pi-base: P000238
lean: TopologyByExample.RealVectorTopologySpace X
lean_invariant: TopologyByExample.Homeomorph.vectorTopology_iff
forms:
  adjective: having a real TVS topology
  predicate: has a real TVS topology
  negation: does not have a real TVS topology
  plural: have real TVS topologies
  plural_negation: do not have real TVS topologies
---
## Definition

A space $X$ **has a real TVS topology** if it admits a real vector space
structure for which addition $X\times X\to X$ and scalar multiplication
$\mathbb R\times X\to X$ are continuous. Negation is then continuous as
multiplication by $-1$. No separation axiom is required.

## Motivation

A topological vector space has a compatible addition and a compatible multiplication by real scalars. The addition makes it a [topological group](../theorems/real-tvs-topology-implies-admits-topological-group-structure.md), and scaling towards zero shows that it is [contractible](../theorems/real-tvs-topology-implies-contractible.md) and [locally contractible](../theorems/real-tvs-topology-implies-locally-contractible.md). Contractibility alone does not suffice: the [unit interval](../spaces/unit-interval/index.md) is contractible, but it is not homogeneous. The [rationals](../spaces/rationals/index.md) are a topological group but do not have the topology of a real topological vector space.
