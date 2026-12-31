---
name: The extent of a punctured ccc complex is its number of vertices and is attained
kind: general
concerns: {properties: [countable-extent, closed-discrete-continuum, corson-compact]}
status: lean
lean: TopologyByExample.Independence.Punctured.extent
---
## Statement

Let $\mathcal C$ be a [ccc complex](punctured-ccc-complex-extent.md) on an
infinite set $E$. The largest cardinality of a closed discrete subspace
of its punctured space $X(\mathcal C)$ is $|E|$.

## Proof

The [singleton supports](punctured-ccc-complex-extent.md) give a closed
discrete set of that size. For each $i\in E$ the set of supports
containing $i$ is compact, being a closed subset of $K(\mathcal C)$ that
misses the deleted point. It therefore meets any closed discrete set
in a finite set. These compact sets cover the punctured space, giving
the upper bound $|E|\cdot\aleph_0=|E|$. $\blacksquare$
