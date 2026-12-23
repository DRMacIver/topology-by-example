---
name: Open and closed sets in dense subspaces of powers
kind: general
status: lean
lean: TopologyByExample.DenseProduct.exists_isClopen
---
## Statement

Let $K$ be a [second countable](../properties/second-countable.md) space and let $J$ be a set. Let $F:X\to K^J$ be a map with dense image, and let $X$ have the initial topology with respect to $F$. Suppose that for every countable set $A\subseteq J$ and every $f\in K^J$ there is some $x\in X$ such that $f$ and $F(x)$ agree on $A$. Then every open and closed set $D\subseteq X$ is equal to $F^{-1}(W)$ for some open and closed set $W\subseteq K^J$.

## Proof

Let $D=F^{-1}(U)$ and $X\setminus D=F^{-1}(V)$ with $U,V\subseteq K^J$ open. Since $F(X)$ is dense, the closure of $F^{-1}(U)$ is $F^{-1}(\overline U)$. As $D$ is closed, $D=F^{-1}(\overline U)$, and in the same way $X\setminus D=F^{-1}(\overline V)$. By the theorem on [closures of open sets in powers](power-open-set-closures-countable-coordinates.md) there is a countable set $A\subseteq J$ such that membership in $\overline U$ and in $\overline V$ depends only on the restriction to $A$.

Let $f\in K^J$, and let $x\in X$ be such that $f$ and $F(x)$ agree on $A$. Then $f\in\overline U$ if and only if $x\in D$, and $f\in\overline V$ if and only if $x\notin D$. So $\overline V$ is the complement of $\overline U$. Hence $W=\overline U$ is open and closed, and $D=F^{-1}(W)$. $\blacksquare$
