---
name: 'Spaces with the cofinite topology have torsion-free fundamental groups'
kind: implication
hypotheses: [has-cofinite-topology]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.HasCofiniteTopology.torsionFreeFundamentalGroup
---
## Statement

Every space with the [cofinite topology](../properties/has-cofinite-topology.md)
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

All [positive homotopy groups vanish](cofinite-positive-homotopy-groups.md).
In particular, no fundamental group has a nonidentity element of finite order. $\blacksquare$
