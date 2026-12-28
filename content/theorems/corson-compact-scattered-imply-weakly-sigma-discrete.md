---
name: Scattered Corson compacta are weakly σ-discrete
kind: implication
hypotheses: [corson-compact, scattered]
conclusion: weakly-sigma-discrete
status: lean
lean: TopologyByExample.CompactHausdorff.scattered_corson_weaklySigmaDiscrete
---
## Statement

Every [scattered](../properties/scattered.md)
[Corson compact](../properties/corson-compact.md) space is
[weakly σ-discrete](../properties/weakly-sigma-discrete.md).

## Proof

Use the [point-finite neighbourhood assignment](corson-compact-scattered-point-finite-assignment.md).
Its [multiplicity levels](point-finite-assignment-t1-weakly-sigma-discrete.md)
give the decomposition since the space is Hausdorff. $\blacksquare$
