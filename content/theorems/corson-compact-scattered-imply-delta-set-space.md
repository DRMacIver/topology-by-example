---
name: 'Scattered Corson compacta are $\Delta$-spaces'
kind: implication
hypotheses: [corson-compact, scattered]
conclusion: delta-set-space
status: lean
lean: TopologyByExample.CompactHausdorff.scattered_corson_delta
---
## Statement

Every [scattered](../properties/scattered.md)
[Corson compact](../properties/corson-compact.md) space is a
[$\Delta$-space](../properties/delta-set-space.md).

## Proof

Use the [point-finite neighbourhood assignment](corson-compact-scattered-point-finite-assignment.md)
and [expand the decreasing sets](point-finite-assignment-delta-set-space.md)
by its neighbourhoods. $\blacksquare$
