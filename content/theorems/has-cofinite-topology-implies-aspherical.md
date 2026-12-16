---
name: 'Spaces with the cofinite topology are aspherical'
kind: implication
hypotheses: [has-cofinite-topology]
conclusion: aspherical
status: lean
lean: TopologyByExample.HasCofiniteTopology.aspherical
---
## Statement

Every space with the [cofinite topology](../properties/has-cofinite-topology.md)
is [aspherical](../properties/aspherical.md).

## Proof

All [positive homotopy groups vanish](cofinite-positive-homotopy-groups.md).
This includes every degree at least two. $\blacksquare$
