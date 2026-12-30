---
name: 'A continuous bijection between the two refinements'
order: 10
status: lean
lean: TopologyByExample.RigidTraces.forget_bijective
---
## Statement

Sending each point to its underlying branch is a continuous
bijection from the [rigid sum](../index.md) onto the
[rigid clopen refinement of Baire space](../../rigid-traces/index.md).

## Proof

Each branch belongs to exactly one eventual equality class.
On each summand the map is the subspace inclusion, hence continuous.
By the definition of the sum topology it is continuous on the sum. $\blacksquare$
