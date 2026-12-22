---
name: "Semilocal simple connectivity from an abelian fundamental group"
kind: implication
hypotheses: [t2, normal, dim-at-most-one, path-connected, abelian-fundamental-group]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.DendriteCriteria.semiSimple_of_abelian
---
## Statement

A path connected normal Hausdorff space of dimension at most one with
[abelian fundamental group](../properties/abelian-fundamental-group.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

There is [at most one circle](dimension-one-abelian-unique-circle.md).
If there is one, each point has an open neighbourhood missing at
least one point of that circle. In either case every point has a
neighbourhood containing no circle.
Hence the space is
[semilocally simply connected](no-circle-nearby-semilocally-simple.md). $\blacksquare$
