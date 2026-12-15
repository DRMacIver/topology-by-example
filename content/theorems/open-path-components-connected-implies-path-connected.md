---
name: A space that has open path components and is connected is path connected
kind: implication
hypotheses:
- open-path-components
- connected
conclusion: path-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.a2_3
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a2_3 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is connected](../properties/connected.md), then $X$ [is path connected](../properties/path-connected.md).

## Proof

The path components partition $X$. If $x,y\in X$ belonged to different
path components, the path component of $x$ and the union of all the others would
be disjoint nonempty open sets covering $X$. This contradicts connectedness,
so any two points are joined by a path. $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is connected and has open path components.
* [The Erdős star](../spaces/erdos-star/index.md) is connected and is not path connected.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) has open path components and is not path connected.
