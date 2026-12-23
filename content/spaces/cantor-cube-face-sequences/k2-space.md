---
value: true
status: lean
lean: inferInstance
---
Let $A\subseteq X$ be a set such that $f^{-1}(A)$ is closed for all continuous maps $f\colon K\to X$ on compact
Hausdorff spaces $K$. We show that $A$ is closed.

1. The inclusion of $C$ into $X$ is such a map. So $A\cap C$ is closed in $C$.
2. Let $d_n\notin A$. The points $z_{n,m}$ converge to $d_n$. They define a continuous map from the one-point
   compactification of $\mathbb N$ to $X$. The preimage of $A$ is closed and does not contain the point at infinity,
   so it is finite. Hence $z_{n,m}\notin A$ for all but finitely many $m$.
3. Let $z_{n,m}\notin A$ and $i\in\mathbb N$. The points $b_{n,m,i}(l)$ converge to $z_{n,m}$ as $l\to\infty$. As
   before, $b_{n,m,i}(l)\notin A$ for all but finitely many $l$. $\blacksquare$
