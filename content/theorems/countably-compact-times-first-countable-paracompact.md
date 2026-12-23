---
name: Products of countably compact spaces and first-countable paracompact spaces
kind: transfer
operator: product
clauses:
  - [~arg1.countably-compact, ~arg2.first-countable, ~arg2.paracompact, result.countably-paracompact]
  - [~arg1.first-countable, ~arg1.paracompact, ~arg2.countably-compact, result.countably-paracompact]
status: lean
lean: TopologyByExample.countablyParacompactSpace_prod_of_countablyCompact_firstCountable
---
## Statement

If $X$ is [countably compact](../properties/countably-compact.md) and $Y$ is [first countable](../properties/first-countable.md) and [paracompact](../properties/paracompact.md), then the [products](../operators/product.md) $X\times Y$ and $Y\times X$ are [countably paracompact](../properties/countably-paracompact.md).

## Proof

The two products are homeomorphic, so we consider $X\times Y$. We may assume that it is not empty. Let $\{U_0,U_1,\dots\}$ be a countable open cover, enumerated with repetitions if it is finite, and let $G_n=U_0\cup\dots\cup U_n$.

*Claim. Every point $y\in Y$ has a neighbourhood $V$ with $X\times V\subseteq G_n$ for some $n$.* Let $V_0\supseteq V_1\supseteq\cdots$ be a neighbourhood base at $y$. If the claim fails, then for every $n$ there is a point $(x_n,y_n)\in(X\times V_n)\setminus G_n$. As $X$ is countably compact, the sequence $(x_n)$ has a cluster point $x$. We have $(x,y)\in G_m$ for some $m$. There are neighbourhoods $A$ of $x$ and $B$ of $y$ with $A\times B\subseteq G_m$. Since $y_n\to y$, there is $n\ge m$ with $x_n\in A$ and $y_n\in B$. So $(x_n,y_n)\in G_m\subseteq G_n$, a contradiction.

For $y\in Y$ choose an open neighbourhood $V_y$ and a number $n(y)$ with $X\times V_y\subseteq G_{n(y)}$. As $Y$ is paracompact, there is a locally finite open cover $\{W_y:y\in Y\}$ with $W_y\subseteq V_y$ for all $y$. The sets $(X\times W_y)\cap U_k$ with $y\in Y$ and $k\le n(y)$ are open, and each of them lies in a member of the given cover. They cover $X\times Y$: a point $(x,z)$ with $z\in W_y$ lies in $G_{n(y)}$. If a neighbourhood $N$ of $z$ meets only finitely many sets $W_y$, then $X\times N$ meets only finitely many of the sets $(X\times W_y)\cap U_k$. So the family is locally finite. $\blacksquare$
