---
value: true
status: lean
lean: inferInstance
---
Let $A\subseteq X$ be an irreducible closed set. We show that $A$ is a singleton. As $X$ is [$T_1$](t1.md), this
suffices.

The set $A\cap C$ has at most one point. Indeed, let $x,y\in A\cap C$ be distinct. There is an open and closed set
$O\subseteq C$ with $x\in O$ and $y\notin O$. The sets $O^{*}$ and $(C\setminus O)^{*}$ are disjoint open subsets of
$X$ that meet $A$. This is impossible, since $A$ is irreducible.

So if $A$ contains no point $z_{n,m}$, it is a singleton. Let $z_{n,m}\in A$ and $D=A\setminus\{z_{n,m}\}$. The set
$D\cap C$ is finite. If $d_k\notin D$, then $d_k\notin A$, and so $z_{k,j}\notin A$ for all but finitely many $j$.
Hence $D$ [is closed](index.md). As the irreducible set $A$ is the union of the closed sets $D$ and $\{z_{n,m}\}$, it
is contained in one of them. So $A=\{z_{n,m}\}$. $\blacksquare$
