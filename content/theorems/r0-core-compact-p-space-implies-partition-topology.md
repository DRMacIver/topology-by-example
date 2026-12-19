---
name: Core-compact R₀ P-spaces have partition topologies
kind: implication
hypotheses: [r0, p-space, core-compact]
conclusion: partition-topology
status: lean
lean: TopologyByExample.QuotientCoverTests.partition_of_core
---
## Statement

Every [core-compact](../properties/core-compact.md) [R₀](../properties/r0.md)
[P-space](../properties/p-space.md) has a
[partition topology](../properties/partition-topology.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is a
[core-compact](kolmogorov-quotient-core-compact.md)
[T₁](kolmogorov-quotient-r0.md) [P-space](kolmogorov-quotient-p-space.md).
It is therefore [discrete](core-compact-t1-p-space-implies-discrete.md),
which [gives a partition topology](kolmogorov-quotient-partition-topology.md)
on the original space. $\blacksquare$
