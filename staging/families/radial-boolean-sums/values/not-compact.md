---
property: compact
value: false
status: lean
lean: TopologyByExample.RadialTopology.BooleanSum.not_compactSpace
---
We show more, for later use.

*Claim. Let $x\in X$ and let $s\subseteq I$ be finite. There is a closed set $A\subseteq X\setminus\{x\}$ such that for every compact $K\subseteq X$ there is $y\in A\setminus K$ that agrees with $x$ on $s$.* Choose distinct elements $b_0,b_1,\dots$ of $I$ outside $s$ and the support of $x$. Let
$y_n=x+u_{b_0}+\dots+u_{b_n}$. This is an element of $X$ that agrees with $x$ on $s$. Choose a countable $D\subseteq I$ with $y_n\in X_D$ for all $n$. By (C) in the [definition](../index.md) the sets $A_k=\{z\in X_D:z_{b_k}=1\}$ are closed. Let $A=A_0$. Then $x\notin A$, and $y_n\in A$ for all $n$.

Suppose that a compact set $K$ contains infinitely many $y_n$. Then the sequence $(y_n)$ has a cluster point $y\in K$. For every $k$ we have $y_n\in A_k$ for $n\ge k$, and so $y\in A_k$. Hence $y_{b_k}=1$ for all $k$. This is impossible, as $y$ has finite support. So $y_n\notin K$ for all but finitely many $n$.

For $K=X$ the claim shows that $X$ is not compact. $\blacksquare$
