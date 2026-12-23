---
name: The square of a space inside its free topological groups
kind: general
status: lean
lean: TopologyByExample.isClosedEmbedding_square_freeTopGroups
concerns:
  properties: [normal, countably-paracompact]
---
## Statement

Let $X$ be a [Tychonoff](../properties/tychonoff-space.md) space. The map $(x,y)\mapsto x+2y$ is a closed embedding of $X\times X$ into the [free abelian topological group](../operators/free-abelian-topological-group.md) $A(X)$. The map $(x,y)\mapsto xy^2$ is a closed embedding of $X\times X$ into the [free topological group](../operators/free-topological-group.md) $F(X)$.

## Proof

*The abelian group.* Write $s_X(x,y)=x+2y$. This map is continuous. It is injective: the element $x+2y$ has coefficients $1$ at $x$ and $2$ at $y$ if $x\neq y$, and the single coefficient $3$ if $x=y$.

Let $K=\beta X$ be the [Stone–Čech compactification](../glossary/stone-cech-compactification.md) of $X$. The inclusion $X\subseteq K$ extends to a continuous homomorphism $j:A(X)\to A(K)$, which is injective. The space $K\times K$ is compact and [$A(K)$ is Hausdorff](markov-free-abelian-topological-group.md), so $s_K$ is a closed embedding. Since $j\circ s_X$ is the restriction of $s_K$ to $X\times X$, it is an embedding, and therefore so is $s_X$.

The image of $s_X$ is $j^{-1}(s_K(K\times K))$. Indeed, let $g\in A(X)$ with $j(g)=a+2b$, where $a,b\in K$. The points with nonzero coefficient in $j(g)$ belong to $X$, and $a$ and $b$ are among them. So $a,b\in X$, and $g=a+2b$ because $j$ is injective. As $s_K(K\times K)$ is closed, so is the image of $s_X$.

*The free group.* Let $t(x,y)=xy^2$ and let $\pi:F(X)\to A(X)$ be the continuous homomorphism that fixes the points of $X$. The map $t$ is continuous and $\pi\circ t=s_X$ is an embedding, so $t$ is an embedding. Let $g$ be in the closure of the image of $t$, and let $(t(x_i,y_i))$ be a net converging to $g$. Then $s_X(x_i,y_i)\to\pi(g)$. As $s_X$ is a closed embedding, $(x_i,y_i)$ converges to some $(x,y)$, and $g=t(x,y)$ because [$F(X)$ is Hausdorff](markov-free-topological-group.md). $\blacksquare$
