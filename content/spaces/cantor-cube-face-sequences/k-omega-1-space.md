---
value: true
status: lean
lean: TopologyByExample.CubeFaces.kOmega
---
For $N\in\mathbb N$ let $K_N=C\cup\{z_{n,m}:n<N\}$. This is the union of the compact set $C$ and the finitely many
convergent sequences $\{d_n\}\cup\{z_{n,m}:m\in\mathbb N\}$ with $n<N$. So it is compact. The sets $K_N$ increase and
cover $X$.

Let $A\subseteq X$ be a set such that $A\cap K_N$ is closed in $K_N$ for all $N$. For each $N$ choose a closed set
$B_N\subseteq X$ with $B_N\cap K_N=A\cap K_N$. We show that $X\setminus A$ is open.

1. The set $A\cap C=B_0\cap C$ is closed in $C$.
2. Let $d_n\notin A$. Then $d_n\notin B_{n+1}$, so $z_{n,m}\notin B_{n+1}$ for all but finitely many $m$. For these
   $m$ also $z_{n,m}\notin A$.
3. Let $z_{n,m}\notin A$. Then $z_{n,m}\notin B_{n+1}$, so for each $i$ the set $B_{n+1}$ contains only finitely many
   of the points $b_{n,m,i}(l)$. It has the same trace on $C$ as $A$. $\blacksquare$
