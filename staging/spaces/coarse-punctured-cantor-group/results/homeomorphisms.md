---
name: The homeomorphisms
order: 2
status: lean
lean: TopologyByExample.TamePieces.homeomorphisms
---
## Statement

Let $\mathcal P$ be the set of homeomorphisms $g$ of $C$ with $g(0)=0$ for which $\{x+g(x):x\in C\}$ is finite.
Every homeomorphism of the space $W$ is the restriction of a member of $\mathcal P$, and every
member of $\mathcal P$ restricts to a homeomorphism of $W$.

## Proof

Few sets are countable. If $A$ is few, witnessed by the finite set $F$, let $U_n$ be the union of the cylinders of length
$n$ about the points of $F$. Then $A\setminus F$ is the union of the finite sets
$A\setminus U_n\setminus F$. So tame sets are countable, and $W$ is not tame.

*Members of $\mathcal P$ give homeomorphisms.* Let $g\in\mathcal P$ and let $E$ be tame, so that
$E\setminus\bigcup_i(Z_{h_i}+t_i)$ is few for finitely many pairs $(h_i,t_i)$. Let $D=\{x+g(x):x\in C\}$. If
$x\in Z_{h_i}+t_i$, then $g(x)\in Z_{h_i}+t_i+d$ with $d=x+g(x)\in D$. So up to few points $g(E)$ is covered by the
finitely many sets $Z_{h_i}+t_i+d$ with $d\in D$. It is also closed in the subspace topology, and hence it is tame. The set
$\{x+g^{-1}(x):x\in C\}$ is equal to $D$, so $g^{-1}\in\mathcal P$, and the same holds for $g^{-1}$.

*Every homeomorphism is continuous for the Cantor topology.* Let $\sigma$ be a homeomorphism of $W$. Since $W$ is not
tame, $\sigma$ and $\sigma^{-1}$ map tame sets to tame sets. Extend $\sigma$ to a bijection $g$ of $C$ by $g(0)=0$.

Let $u_n\to x$ in $C$ and $g(u_n)\to z$ with $z\ne 0$. We show that $z=g(x)$. For $N\in\mathbb N$ let
$T_N=\{x\}\cup\{u_n:n\ge N\}$. This set is closed in $C$ and few, so $T_N\setminus\{0\}$ is tame, and
$g(T_N)\setminus\{0\}$ is closed in $W$ in the subspace topology. It contains $g(u_n)$ for all large $n$, and therefore it
contains the limit $z$. So for every $N$ either $z=g(x)$ or $z=g(u_n)$ for some $n\ge N$. If $z\ne g(x)$, then
$u_n=g^{-1}(z)$ for infinitely many $n$, so $x=g^{-1}(z)$, a contradiction.

Let now $u_n\to x$ be arbitrary. Every subsequence of $(g(u_n))$ has a further subsequence that converges to some $z\in C$. We show
that $z=g(x)$, which proves that $g$ is continuous at $x$. If $z\ne0$, this was just shown. If $z=0$
and $x\ne0$, apply the same argument to $\sigma^{-1}$ and the sequence of the values $g(u_n)$, whose images $u_n$ converge to $x\ne0$. It gives $x=g^{-1}(0)=0$, a contradiction. If
$z=0$ and $x=0$, then $g(x)=0=z$.

So $g$ is a continuous bijection of the compact Hausdorff space $C$, and hence a homeomorphism.

*The set $\{x+g(x):x\in C\}$ is finite.* Otherwise $g\in\mathcal W$. Let $E=\overline{Z_g}\setminus\{0\}$. This set is closed in the
subspace topology, and $\overline{Z_g}\setminus Z_g$ is few by the properties of [the sequences](sequences.md). So
$E$ is tame, and then $g(E)$ is tame. Therefore $g(E)\setminus\bigcup_i(Z_{h_i}+t_i)$ is few for finitely many
pairs $(h_i,t_i)$. Each of the sets $g(Z_g)\cap(Z_{h_i}+t_i)$ is few. Hence $g(Z_g)$ is few, and then
$Z_g$ is few, a contradiction. $\blacksquare$
