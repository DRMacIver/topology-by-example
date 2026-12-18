---
value: false
status: lean
lean: TopologyByExample.UltrafilterBlockTree.not_countablyParacompact
---
Write $y_n=o_{0,n}$ and $z_n=(y_n)_{0,0}$. For each $k$ remove all
$z_n$ with $n\ge k$ to form $U_k$. Each block loses at most one
child, so the $U_k$ form a countable open cover.

If a locally finite open refinement covered the space, some open
neighbourhood $W$ of $o$ would meet only finitely many refinement
members. For infinitely many $n$ we have $y_n\in W$. For each such $n$
every member covering $z_n$ meets $W$, since both contain children
of $B(y_n,0)$ on sets of indices in $\mathcal F$. Thus finitely many
members cover infinitely many $z_n$, whereas each lies in some $U_k$
and covers only finitely many. $\blacksquare$
