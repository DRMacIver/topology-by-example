---
name: Ultrafilter bridge tree with a doubled point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DoubledBridgePoint
  module: TopologyByExample.Spaces.DoubledBridgePoint
forms:
  subject: the ultrafilter bridge tree with a doubled point
---
## Definition

Let $B$ be the [ultrafilter bridge tree over a point](../bridge-tree-point/index.md)
and let $p$ be the unique point of its starting space.
Take the disjoint union of two copies of $B$ and identify the two copies of each
point other than $p$. Give the resulting space $X$ the quotient topology.
Write $p_0$ and $p_1$ for the two copies of $p$, and $\pi:X\to B$ for the
continuous map that identifies them. Each sheet $X\setminus\{p_i\}$ is open
and maps homeomorphically onto $B$. Indeed, for any open $U\subseteq B$ its
copy in one sheet has preimage $U$ in one summand and $U\setminus\{p\}$ in
the other, both open since $B$ is [Hausdorff](../bridge-tree-point/t2.md).

## Description

The two points over $p$ have [no disjoint neighbourhoods](t2.md).
The space is [paracompact](paracompact.md) and [biconnected](biconnected.md),
and the complement of every point [contains a connected subset with at least two points](has-dispersion-point.md).
