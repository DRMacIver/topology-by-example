---
value: false
status: lean
lean: TopologyByExample.StratifiedCantor.isMeagre_univ
lean_proof: "fun h => h TopologyByExample.StratifiedCantor.isMeagre_univ"
---
Every nonempty open set contains $U\cap T_p$ for some nonempty open $U\subseteq C$ and some $p\in P$
with $p\neq0$. Indeed it contains $\{y\in U:r(y)\geq q\}$ for some such $U$ and some $q\in P$, and there
is $p\geq q$ with $p\neq0$.

The set $r^{-1}(0)$ is closed, since its complement is the union of the open sets $\{y:r(y)\geq p\}$
with $p\neq0$. The set $N$ is compact, hence closed, in $C$. Neither set meets $T_p$ for $p\neq0$, so both are
nowhere dense.

For $p\in P$ and $n\in\mathbb N$ let $F_{p,n}$ be the set of $x\in C$ with $x_k=s_p(k)$ for all $k\geq n$. It
is closed in $C$. Let $U\subseteq C$ be nonempty and open and let $p'\in P$. Every finite sequence
extends to an element of $T_{p'}$ whose term at some index $k\geq n$ differs from $s_p(k)$. So
$U\cap T_{p'}\not\subseteq F_{p,n}$, and $F_{p,n}$ is nowhere dense.

The space is the union of $r^{-1}(0)$, $N$ and the countably many sets $F_{p,n}$. $\blacksquare$
