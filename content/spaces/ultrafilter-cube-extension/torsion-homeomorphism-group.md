---
value: false
status: lean
lean: TopologyByExample.UltrafilterCubeExtension.not_torsionHomeomorphismGroup
---
Call a coordinate $(S,q)$ of $Y$ *central* if $S=\emptyset$; no face $K_p$ constrains such a
coordinate, since $p\notin\emptyset$.

Choose an injection $\ell\colon\mathbb Z\to P$ and a permutation $\tau$ of $P$ with
$\tau(\ell(m))=\ell(m+1)$ for all $m$ and $\tau(q)=q$ for $q\notin\ell(\mathbb Z)$. Let
$\sigma\colon Y\to Y$ be given by $\sigma(x)(\emptyset,q)=x(\emptyset,\tau(q))$ and
$\sigma(x)(i)=x(i)$ for every non-central coordinate $i$. It is a homeomorphism of the cube, with
inverse induced by $\tau^{-1}$, and it maps every face onto itself since it only moves central
coordinates. Extend it to $X$ by fixing every $a_p$. The extension $\Sigma$ is a homeomorphism of
$X$: the preimage of a basic neighbourhood $\{a_p\}\cup(V\setminus K_p)$ is
$\{a_p\}\cup(\sigma^{-1}(V)\setminus K_p)$, where $\sigma^{-1}(V)$ is open and contains $K_p$, and
the same holds for the inverse.

Let $x_0\in Y$ be the point with value $1$ at the central coordinate $(\emptyset,\ell(0))$ and
value $0$ elsewhere. For $n\ge1$ we have $\sigma^n(x_0)(\emptyset,q)=x_0(\emptyset,\tau^n(q))$.
At $q=\ell(0)$ this equals $1$ only if $\tau^n(\ell(0))=\ell(n)$ equals $\ell(0)$. As $\ell$ is
injective and $n\ne0$, it does not. So $\Sigma^n(x_0)\ne x_0$ for every $n\ge1$, and $\Sigma$ has
infinite order. $\blacksquare$
