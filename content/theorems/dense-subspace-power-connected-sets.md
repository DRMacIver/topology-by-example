---
name: Connected open sets in dense subspaces of powers
kind: general
concerns:
  properties: [connected]
status: lean
lean: TopologyByExample.DenseProduct.isPreconnected
---
## Statement

Let $K$ be a [second countable](../properties/second-countable.md) space and let $C$ be a set. Let $F\colon X\to K^C$ be a map with dense image, and let $X$ have the initial topology with respect to $F$. For example, $X$ can be a dense subspace of $K^C$ with $F$ the inclusion.

Let $N\subseteq X$ be open. Suppose that for every countable set $J\subseteq C$ and all $x,y\in N$ there is a connected set $\Phi\subseteq K^C$ that contains $F(x)$ and $F(y)$, such that every $f\in\Phi$ agrees on $J$ with $F(z)$ for some $z\in N$. Then $N$ is not the union of two disjoint nonempty open sets.

## Proof

If $W\subseteq K^C$ is open, then the closure of $F^{-1}(W)$ is $F^{-1}(\overline W)$. For $F^{-1}(W)=F^{-1}(W\cap F(X))$, and its closure is the preimage of the closure of $W\cap F(X)$. This closure is $\overline W$, because $F(X)$ is dense.

Suppose that $N$ is the union of disjoint nonempty open sets $N_0$ and $N_1$. Let $N_0=F^{-1}(W_0)$ and $N_1=F^{-1}(W_1)$ with $W_0,W_1\subseteq K^C$ open. By the theorem on [closures of open sets in powers](power-open-set-closures-countable-coordinates.md) there is a countable set $J$ such that membership in $\overline{W_0}$ and in $\overline{W_1}$ depends only on the restriction to $J$. Choose $x\in N_0$ and $y\in N_1$, and let $\Phi$ be as in the assumption.

Let $f\in\Phi$, and let $z\in N$ be such that $f$ and $F(z)$ agree on $J$. If $z\in N_0$, then $F(z)\in W_0$ and so $f\in\overline{W_0}$. If $z\in N_1$, then $f\in\overline{W_1}$. So $\Phi$ is covered by the closed sets $\overline{W_0}$ and $\overline{W_1}$. The first contains $F(x)$, and the second contains $F(y)$. As $\Phi$ is connected, there is $f\in\Phi$ that lies in both. Let $z\in N$ be such that $f$ and $F(z)$ agree on $J$. Then $F(z)$ lies in both closures, and so $z$ lies in the closures of $N_0$ and of $N_1$. But $z$ lies in one of these sets, which is an open neighbourhood of $z$ disjoint from the other one. This is a contradiction. $\blacksquare$
