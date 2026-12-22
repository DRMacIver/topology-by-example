---
value: false
status: lean
lean: TopologyByExample.CohenCantor.not_lindelofSpace
---
Let $F=\{\hat y:y\in\{0,1\}^{\mathbb N}\}$. It consists of the $x\in C$ with terms in $\{0,1\}$ such that
$x_{\langle i,j\rangle}=x_{\langle i,j'\rangle}$ for all $i,j,j'$, so it is closed in $C$ and hence in the space. The open sets
$\{x:r(x)\geq p\}$ with $p\in P\setminus\{\emptyset\}$ cover $F$.

Suppose that the space is Lindelöf. Then there is a countable set $A\subseteq P\setminus\{\emptyset\}$ such that every point $x\in F$ satisfies
$r(x)\geq q$ for some $q\in A$. Since $r(\hat y)=p_y$, every element of $P\setminus\{\emptyset\}$ is above some element of $A$. But
the functions $p\in P$ with exactly one element in their domain are minimal in $P\setminus\{\emptyset\}$, so they all belong to $A$. There are uncountably many of them, a contradiction. $\blacksquare$
