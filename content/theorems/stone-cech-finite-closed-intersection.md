---
name: Finite families of closed sets with empty intersection in the Stone–Čech compactification
kind: general
concerns:
  properties: [normal]
status: lean
lean: TopologyByExample.biInter_closure_stoneCechUnit_eq_empty
---
## Statement

Let $X$ be [normal](../properties/normal.md), and write
$j:X\to\beta X$ for the canonical
[Stone–Čech map](../glossary/stone-cech-compactification.md).
If a finite family of closed sets $F_i\subseteq X$ has empty
intersection, then $\bigcap_i\overline{j(F_i)}=\varnothing$.

## Proof

For the empty family the hypothesis gives $X=\varnothing$, so density
of the image of $j$ gives $\beta X=\varnothing$. The case of one set
is immediate. For a larger family, write $F$ for one member and $G$
for the intersection of all the others. By normality choose an open
$U$ containing $F$ with $\overline U\cap G=\varnothing$.

Suppose $p$ belongs to the closures of the images of all members.
For each remaining member $H$ we have
$$
H\subseteq (H\cap\overline U)\cup(H\setminus U).
$$
Since $F$ and $H\setminus U$ are disjoint closed sets,
[the closures of their images are disjoint](disjoint-stone-cech-hulls.md).
Hence $p\in\overline{j(H\cap\overline U)}$ for every such $H$.
But the sets $H\cap\overline U$ have empty intersection, contradicting
the induction hypothesis. $\blacksquare$
