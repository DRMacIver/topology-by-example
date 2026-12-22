---
value: true
status: lean
lean: TopologyByExample.LinedStar.quasiSober
---
## Proof

Let $F$ be an irreducible closed set. We find a point $x\in F$ which belongs to every open set meeting $F$. Then $F=\overline{\{x\}}$. In each case we give an open neighbourhood $W$ of $x$ such that every neighbourhood of a point of $W\cap F$ contains $x$. This suffices: if $V$ is an open set meeting $F$, then $V\cap W\cap F$ is nonempty by irreducibility, so $x\in V$.

*Case 1.* Suppose that $F$ contains an isolated point $x$. Take $W=\{x\}$.

*Case 2.* Suppose that $F$ contains no isolated point, but contains some $s_a$. Take $x=s_a$ and $W=U_{a,0}$. The points of $W\cap F$ are $s_a$ and points $\ell_{a,n}$, and each neighbourhood of $\ell_{a,n}$ contains $s_a$.

*Case 3.* Otherwise $F$ consists of points $\ell_{a,n}$. Choose an index $a$ occurring among them. Since $s_a\notin F$ and $F$ is closed, some $U_{a,m}$ is disjoint from $F$. So there is a greatest $n$ with $\ell_{a,n}\in F$. Take $x=\ell_{a,n}$ and $W=U_{a,n}$. Then $W\cap F=\{x\}$. $\blacksquare$
