---
name: 'Quotients with strongly connected fibres preserve and reflect zero-set separation'
kind: general
concerns:
  properties: [strongly-connected, zero-set-f-space, strongly-zero-dimensional]
status: lean
lean: TopologyByExample.CozeroFibres.zero_separation
---
## Statement

Let $q:X\to Y$ be a quotient map. Suppose all continuous real
functions on $X$ are constant on each fibre. This holds, for
instance, if each fibre is
[strongly connected](../properties/strongly-connected.md).
Then $X$ and $Y$ agree on both the
[zero-set F-space property](../properties/zero-set-f-space.md)
and [strong zero-dimensionality](../properties/strongly-zero-dimensional.md).

## Proof

Every continuous real function on $X$ descends to $Y$ by the
quotient property. Thus taking preimages gives bijections
between the
[zero sets and between the cozero sets](../glossary/zero-and-cozero-sets.md)
of the two spaces. The same holds for clopen sets, using their indicator
functions. These bijections preserve and reflect inclusion,
complementation and disjointness by surjectivity.

Consequently, enlarging disjoint cozero sets to disjoint zero
sets is equivalent on both sides, as is separating disjoint
zero sets by a clopen set and its complement. $\blacksquare$
