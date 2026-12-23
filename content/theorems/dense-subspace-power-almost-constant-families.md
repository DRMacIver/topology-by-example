---
name: Almost constant families in dense subspaces of powers
kind: general
status: lean
lean: TopologyByExample.DenseProduct.closure_of_const
---
## Statement

Let $K$ be a [second countable](../properties/second-countable.md) space and let $C$ be a set. Let $F\colon X\to K^C$ be a map with dense image, and let $X$ have the initial topology with respect to $F$. For example, $X$ can be a dense subspace of $K^C$ with $F$ the inclusion.

Let $(x_i)_{i\in I}$ be a family of points of $X$. Suppose that for every countable set $J\subseteq C$ there is a function $c\colon C\to K$ such that $F(x_i)$ and $c$ agree on $J$ for all but countably many $i$. If $U\subseteq X$ is open and $x_i\in U$ for uncountably many $i$, then $x_i\in\overline U$ for all but countably many $i$.

## Proof

If $W\subseteq K^C$ is open, then the closure of $F^{-1}(W)$ is $F^{-1}(\overline W)$. For $F^{-1}(W)=F^{-1}(W\cap F(X))$, and its closure is the preimage of the closure of $W\cap F(X)$. This closure is $\overline W$, because $F(X)$ is dense.

Let $U=F^{-1}(W)$ with $W\subseteq K^C$ open. By the theorem on [closures of open sets in powers](power-open-set-closures-countable-coordinates.md) there is a countable set $J$ such that membership in $\overline W$ depends only on the restriction to $J$. Let $c$ be as in the assumption for this $J$. Since $x_i\in U$ for uncountably many $i$, there is one of them for which $F(x_i)$ and $c$ agree on $J$. Then $F(x_i)\in W$. If $x_j$ is any point for which $F(x_j)$ and $c$ agree on $J$, then $F(x_j)$ and $F(x_i)$ agree on $J$, and so $F(x_j)\in\overline W$. Hence $x_j\in F^{-1}(\overline W)=\overline U$. This holds for all but countably many $j$. $\blacksquare$
