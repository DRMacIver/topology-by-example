---
value: false
status: lean
lean: TopologyByExample.GraphProducts.RealProjectiveThreeSpace.nonhomogeneous
---
Write the product as $P\cup Q$ where each piece is the product of
one loop with the second factor. Retract onto $P$ by collapsing the
other loop, and call this retraction $r$. It has singleton fibres over
$P\setminus Q$. Fix a point $p$ of $P\cap Q$ and a small open coordinate
cube $U$ around $p$ in $P$.

If the product were homogeneous, strong local homogeneity of
finite-dimensional homogeneous CW-complexes would give a homeomorphism
$g$ supported in $r^{-1}(U)$ carrying a nearby point of $Q\setminus P$
to $p$. Thus $p\notin g(P)$.

Yet $f=r\circ g|_P$ preserves $U$ and is the identity off $U$. It
hits every point $y$ of $U$, by Brouwer's fixed-point theorem applied
to $v\mapsto y+v-f(v)$ in a concentric closed coordinate cube four
times as wide. Consequently $g(P)$ contains $U\setminus Q$ and by
compactness its closure, which includes $p$. $\blacksquare$
