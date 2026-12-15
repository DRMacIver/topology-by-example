---
name: 'Spaces with the cofinite topology have finite fundamental groups'
kind: implication
hypotheses: [has-cofinite-topology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.HasCofiniteTopology.finiteFundamentalGroup
---
## Statement

Every space with the [cofinite topology](../properties/has-cofinite-topology.md)
has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

All [positive homotopy groups vanish](cofinite-positive-homotopy-groups.md).
In particular, each fundamental group has one element. $\blacksquare$
