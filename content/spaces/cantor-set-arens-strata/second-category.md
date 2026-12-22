---
value: false
status: lean
lean: TopologyByExample.ArensCantor.isMeagre_univ
lean_proof: "fun h => h TopologyByExample.ArensCantor.isMeagre_univ"
---
The point $o$ is closed in $P$, so $r^{-1}(o)$ is closed. A nonempty open set contains $U\cap r^{-1}(W)$ for some nonempty open sets $U\subseteq X$ and $W\subseteq P$. Since $W$ contains a point other than $o$, the open set is not contained in $r^{-1}(o)$ by density. Hence $r^{-1}(o)$ is nowhere dense.

For $p\neq o$ and $n\in\mathbb N$ let $F_{p,n}=\{x:x_k=t_p(k)\text{ for all }k\geq n\}$, which is closed. Let $U\subseteq X$ and $W\subseteq P$ be open and nonempty, and let $q\in W$. There is $x\in U$ that agrees with $t_q$ from some index on but has $x_k\neq t_p(k)$ for some $k\geq n$: we can choose $x_k$ freely at a large index $k$ that does not matter for membership in $U$. So $x\in U\cap r^{-1}(W)$ and
$x\notin F_{p,n}$. Thus $F_{p,n}$ is nowhere dense.

The space is the union of $r^{-1}(o)$ and the countably many sets $F_{p,n}$. $\blacksquare$
