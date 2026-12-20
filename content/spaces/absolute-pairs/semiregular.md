---
value: true
status: lean
lean: instance
---
*Regular open sets.* For clopen $V\subseteq C$, let $p\notin[V]$.
Choose $z\in p\setminus V$. Every neighbourhood of $p$ contains
$\{z\}$, which has the neighbourhood $[C\setminus V]$ disjoint
from $[V]$. Hence every neighbourhood of $p$ meets the complement
of $\overline{[V]}$. Since $[V]$ is open, this gives
$\operatorname{int}\overline{[V]}=[V]$.

*Basis.* The absolute has a clopen basis by its
[embedding in the Stone space](../../theorems/iliadis-absolute-separation.md).
For $p\in[W]$ with $W$ open in $C$, choose for each $z\in p$
a clopen neighbourhood inside $W$. Their finite union $V$ is
clopen and $p\in[V]\subseteq[W]$. $\blacksquare$
