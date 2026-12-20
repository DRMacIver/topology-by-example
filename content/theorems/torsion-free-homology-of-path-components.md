---
name: Torsion-free homology from the path components
kind: general
concerns:
  properties: [path-connected, torsion-free-homology]
status: lean
lean: TopologyByExample.torsionFreeHomology_of_pathComponents
---
## Statement

If every path component of $X$ has
[torsion-free homology](../properties/torsion-free-homology.md),
then so does $X$.

## Proof

Let $z$ be an integral singular cycle in $X$ with $kz=\partial b$
for some positive integer $k$. Each singular simplex lies in one path
component, which also contains all its faces. Thus retaining just the
simplices in a given component $P$ gives a projection of chains
commuting with the boundary. In $P$ the projected cycle $z_P$ satisfies
$kz_P=\partial b_P$, so $z_P$ bounds in $P$.

Only finitely many components occur in $z$. Summing one filling chain
for each of their projected cycles gives a filling of $z$ in $X$.
$\blacksquare$
