---
name: 'Nonseparating Suslinian plane continua have the fixed point property'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.property_of_suslinian
references:
  - {source: manka-2012-tree-like-fixed-points, locator: "p. 115", note: "the Bell–Sieklucki theorem on invariant indecomposable continua in the boundary"}
---
## Statement

A set is *Suslinian* if every pairwise disjoint family of
nondegenerate compact connected subsets is countable.
Every nonempty Suslinian plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement has the
[fixed point property](../properties/fixed-point-property.md).

## Proof

The complement is dense. Otherwise the continuum contains an
open disc, hence uncountably many disjoint concentric circles of
positive radius, contrary to the Suslinian condition.

Suppose there were a continuous self-map without fixed points.
Choose $x$ as in the [disjoint crossing theorem](planar-forced-crossings.md).
Take disjoint open neighbourhoods of $x$ and its image. Every
subcontinuum meeting both is nondegenerate. The theorem gives
uncountably many pairwise disjoint such subcontinua, again a
contradiction. $\blacksquare$
