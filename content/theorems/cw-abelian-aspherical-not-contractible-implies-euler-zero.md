---
name: Vanishing Euler characteristic for noncontractible compact connected aspherical CW-complexes with abelian fundamental group
kind: implication
hypotheses: [cw-complex, compact, connected, aspherical, abelian-fundamental-group, ~contractible]
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.CWComplexes.cw_abelian_aspherical_eulerZero
---
## Statement

Every [compact](../properties/compact.md) [connected](../properties/connected.md)
[aspherical](../properties/aspherical.md) [CW-complex](../properties/cw-complex.md)
with [abelian fundamental group](../properties/abelian-fundamental-group.md) that
is not [contractible](../properties/contractible.md) has
[Euler characteristic zero](../properties/euler-characteristic-zero.md).

## Proof

The empty space has zero Euler characteristic. Otherwise the space
[has the homotopy type of a torus](cw-abelian-aspherical-torus.md).
Noncontractibility excludes the empty product, so at least one factor is a
circle. The Euler characteristic of a circle is zero and Euler characteristic
is multiplicative on finite products of finite CW-complexes. $\blacksquare$
