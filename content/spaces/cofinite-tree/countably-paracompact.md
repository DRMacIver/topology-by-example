---
value: false
status: lean
lean: TopologyByExample.CofiniteTree.not_countablyParacompact
---
Write $y_n=o_{0,n}$ and mark the grandchild $z_n=(y_n)_{0,0}$.
For each $k$ delete the points $z_n$ with $n\ge k$ and call the
remaining set $U_k$. Each block loses at most one child, so the
sets $U_k$ form a countable open cover.

Suppose a locally finite open refinement covers the tree. Choose
an open neighbourhood $W$ of $o$ meeting only finitely many members
of the refinement. For all sufficiently large $n$ we have $y_n\in W$.
Any member containing $z_n$ then meets $W$, since both contain all
but finitely many children in $B(y_n,0)$. Thus finitely many members
cover a tail of the marked points, although each is contained in a
set $U_k$ containing only finitely many marked points. $\blacksquare$
