---
name: Winning strategies at points give convergent sequences
kind: general
status: lean
lean: TopologyByExample.frechetUrysohnSpace_of_win
concerns:
  properties: [frechet-urysohn]
---
## Statement

Let $x$ be a point of a space $X$. Consider the following game. In each round the first player chooses a neighbourhood of $x$, and the second player then chooses a point of this neighbourhood. The first player wins if the sequence of the chosen points converges to $x$. The first player *has a winning strategy at $x$* if there is a function $\sigma$ that assigns a neighbourhood of $x$ to every finite sequence of points of $X$, such that every sequence $(x_n)$ with $x_n\in\sigma(x_0,\dots,x_{n-1})$ for all $n$ converges to $x$.

If the first player has a winning strategy at every point of $X$, then $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Let $x\in\overline A$, and let $\sigma$ be a winning strategy at $x$. Every neighbourhood of $x$ meets $A$. So one can choose points $x_0,x_1,\dots$ recursively with $x_n\in A\cap\sigma(x_0,\dots,x_{n-1})$. The sequence $(x_n)$ lies in $A$ and converges to $x$. $\blacksquare$
