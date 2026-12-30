---
name: 'A free summand in first homology from bridges'
kind: general
concerns:
  properties: [path-connected, trivial-first-homology, finitely-generated-homology]
status: lean
lean: TopologyByExample.LineBridges.Rows.first_homology
---
## Statement

If $X$ is built by [rows of bridges](line-bridges-constant.md)
over a path connected space $Y$, then
$$
H_1(X;\mathbb Z)\cong H_1(Y;\mathbb Z)\oplus
\bigoplus_{I\times\mathbb N}\mathbb Z.
$$

## Proof

The enlarged space is path connected. Apply the
[degree-one Hurewicz theorem](degree-one-hurewicz.md)
to the [fundamental group splitting](line-bridges-free-product.md).
The abelianisation of a free product is the direct sum of the
abelianisations of its factors. Indeed, homomorphisms to any
abelian group are determined by independent homomorphisms from
the two factors, each factoring through its abelianisation.
The new free group therefore gives one infinite cyclic summand
per bridge. $\blacksquare$
