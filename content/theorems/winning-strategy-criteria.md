---
name: Points with a winning strategy
kind: general
status: lean
lean: TopologyByExample.isWinningPoint_of_cases
concerns:
  properties: [first-countable]
---
## Statement

Let $x$ be a point of a [T₁](../properties/t1.md) space. The first player has a [winning strategy at $x$](winning-strategy-frechet-urysohn.md) in each of the following cases.

- The point $x$ has a countable neighbourhood base.
- The point $x$ has a neighbourhood $N$ such that $N\setminus U$ is finite for every neighbourhood $U$ of $x$.

## Proof

*First case.* Let $B_0\supseteq B_1\supseteq\cdots$ be a neighbourhood base at $x$, and let $\sigma(x_0,\dots,x_{n-1})=B_n$. If $x_n\in B_n$ for all $n$, then $(x_n)$ converges to $x$.

*Second case.* Let $\sigma(x_0,\dots,x_{n-1})=N\setminus(\{x_0,\dots,x_{n-1}\}\setminus\{x\})$. This is a neighbourhood of $x$, since finite sets are closed. Let $(x_n)$ be a sequence with $x_n\in\sigma(x_0,\dots,x_{n-1})$ for all $n$, and let $U$ be a neighbourhood of $x$. If $x_n\notin U$, then $x_n$ is one of the finitely many points of $N\setminus U$. It is different from $x$, so no later term of the sequence equals $x_n$. Hence $x_n\notin U$ for only finitely many $n$. $\blacksquare$
