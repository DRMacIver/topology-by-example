---
name: Tangled sequences and countable paracompactness
kind: general
status: lean
lean: TopologyByExample.not_countablyParacompactSpace_of_tangled
concerns: {properties: [countably-paracompact]}
---
## Statement

Let $f\colon X\to Y$ be continuous and let $(p_n)$ be a sequence in $X$ with the following property. For all open sets $W_n\ni p_n$ there is a point $y\in X$ such that every neighbourhood of $y$ meets $W_n$ for infinitely many $n$. If the points $f(p_n)$ are distinct and every subset of $\{f(p_n):n\in\mathbb N\}$ is closed in $Y$, then $Y$ is not [countably paracompact](../properties/countably-paracompact.md).

## Proof

Suppose that $Y$ is countably paracompact, and put $D=\{f(p_n):n\in\mathbb N\}$. The sets $Y\setminus(D\setminus\{f(p_n)\})$ are open and cover $Y$. Take a locally finite open refinement and choose a member $W'_n$ of it that contains $f(p_n)$. A member of the refinement contains at most one point of $D$, so the sets $W'_n$ are distinct members of the refinement. Hence every point of $Y$ has a neighbourhood that meets $W'_n$ for only finitely many $n$.

The sets $W_n=f^{-1}(W'_n)$ are open and $p_n\in W_n$. Let $y$ be as in the hypothesis and let $V$ be a neighbourhood of $f(y)$ that meets only finitely many $W'_n$. The neighbourhood $f^{-1}(V)$ of $y$ meets $W_n$ for infinitely many $n$, and then $V$ meets $W'_n$ for these $n$. This is a contradiction. $\blacksquare$
