---
name: Weakly locally compact R₀ P-spaces have partition topologies
kind: implication
hypotheses: [r0, p-space, weakly-locally-compact]
conclusion: partition-topology
status: lean
lean: TopologyByExample.QuotientCoverTests.partition_of_weak
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[R₀](../properties/r0.md) [P-space](../properties/p-space.md)
has a [partition topology](../properties/partition-topology.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is a
[weakly locally compact](kolmogorov-quotient-weakly-locally-compact.md)
[T₁](kolmogorov-quotient-r0.md) [P-space](kolmogorov-quotient-p-space.md).
It is therefore [discrete](p-space-weakly-locally-compact-discrete.md),
which [gives a partition topology](kolmogorov-quotient-partition-topology.md)
on the original space. $\blacksquare$
