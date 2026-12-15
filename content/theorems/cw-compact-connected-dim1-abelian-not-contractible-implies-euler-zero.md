---
name: Euler characteristic of a noncontractible finite connected graph with abelian fundamental group
kind: implication
hypotheses:
- cw-complex
- compact
- connected
- dim-at-most-one
- abelian-fundamental-group
- ~contractible
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_abelian_eulerZero
---
## Statement

A [compact](../properties/compact.md) [connected](../properties/connected.md)
[CW-complex](../properties/cw-complex.md) of
[dimension at most one](../properties/dim-at-most-one.md) with
[abelian fundamental group](../properties/abelian-fundamental-group.md)
has [Euler characteristic zero](../properties/euler-characteristic-zero.md)
unless it is [contractible](../properties/contractible.md).

## Proof

The empty space has zero homology in every degree, so its Euler characteristic is zero. In the nonempty case the
space is a finite connected graph. Collapsing a spanning tree gives a homotopy
equivalence with a bouquet of circles. Its fundamental group is free on the
circles, so abelianness allows at most one circle. Noncontractibility rules out
the bouquet with no circles. The circle has Euler characteristic zero.
$\blacksquare$
