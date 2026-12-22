---
name: Homeomorphisms of an ordinal with indiscrete fibres
kind: general
concerns: {properties: [artinian, hereditarily-connected, rigid, abelian-homeomorphism-group, torsion-homeomorphism-group]}
status: lean
lean: TopologyByExample.OrdinalFibres.homeomorphisms
---
## Statement

Let $X$ be an [ordinal with nonempty indiscrete fibres](ordinal-indiscrete-fibres.md)
$F_\xi$ for $\xi<\alpha$. Its homeomorphism group is the direct product
$$
\operatorname{Homeo}(X)\cong \prod_{\xi<\alpha}\operatorname{Sym}(F_\xi)
$$
of the symmetric groups on the fibres.

## Proof

The space is Artinian and hereditarily connected. Thus
[every homeomorphism sends each point to an indistinguishable point](artinian-hereditarily-connected-orbits.md),
preserving each fibre. Conversely, any family of permutations of the fibres
gives a bijection of $X$ preserving every open set, since every open set is
a union of fibres. This is a homeomorphism, and these bijections compose
coordinate by coordinate. $\blacksquare$
