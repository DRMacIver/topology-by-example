---
value: false
status: lean
lean: TopologyByExample.UltrafilterCubeExtension.not_abelianHomeomorphismGroup
---
Call a coordinate $(S,q)$ of $Y$ *central* if $S=\emptyset$; no face $K_p$ constrains such a
coordinate, since $p\notin\emptyset$. Fix distinct labels $q_1,q_2\in P$ and write $c_j$ for the
central coordinate $(\emptyset,q_j)$.

Let $\varphi\colon Y\to Y$ change the value of the coordinate $c_1$ and fix the others. Let
$\sigma\colon Y\to Y$ send $x$ to the point $x'$ with $x'(c_1)=x(c_2)$, $x'(c_2)=x(c_1)$ and
$x'(i)=x(i)$ for every other coordinate $i$. Both are homeomorphisms of the cube, and both map every
face $K_p$ onto itself, since they change only central coordinates. Extend each to $X$ by fixing
every $a_p$. The extensions $\Phi$ and $\Sigma$ are homeomorphisms of $X$: the preimage of a basic
neighbourhood $\{a_p\}\cup(V\setminus K_p)$ under $\Phi$ is
$\{a_p\}\cup(\varphi^{-1}(V)\setminus K_p)$, with $\varphi^{-1}(V)$ open and containing $K_p$,
the preimage of an open subset of $Y$ is open, and likewise for $\sigma$.

Let $e_j\in Y$ be the point with value $1$ at $c_j$ and $0$ elsewhere. Then
$\Sigma(\Phi(0))=\Sigma(e_1)=e_2$, whereas $\Phi(\Sigma(0))=\Phi(0)=e_1$. These differ, so
$\Phi$ and $\Sigma$ do not commute. $\blacksquare$
