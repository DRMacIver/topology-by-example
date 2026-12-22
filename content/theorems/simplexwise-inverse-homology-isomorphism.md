---
name: A continuous bijection whose inverse is continuous on singular simplices preserves homology
kind: general
concerns:
  properties: [euler-characteristic-zero, finitely-generated-homology, torsion-free-homology]
status: lean
lean: TopologyByExample.EulerComponents.homology_iso
---
## Statement

Let $f:X\to Y$ be a continuous bijection. Suppose $f^{-1}\circ\sigma$
is continuous for every singular simplex $\sigma$ of $Y$. Then for
every commutative ring $R$ and every $n\ge 0$,
$$
H_n(X;R)\cong H_n(Y;R).
$$

## Proof

Postcomposition with $f$ and $f^{-1}$ gives mutually inverse bijections
between singular simplices in each degree. These commute with restriction
to faces and thus extend linearly to mutually inverse chain maps.
Passing to homology gives the isomorphism. $\blacksquare$
