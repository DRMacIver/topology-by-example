---
name: Minimal points of compact sets
order: 2
status: lean
lean: TopologyByExample.FiniteSubsetOrder.Coarse.finite_minimal
---
## Statement

A compact subset $K$ of $X$ has only finitely many minimal points.

## Proof

Suppose that $N$ is a countably infinite set of minimal points of $K$. For $n\in N$ let $V_n$ be
the complement of ${\downarrow}(N\setminus\{n\})$, an open set.

These sets cover $K$. Suppose that $k\in K$ is in none of them, and choose any $n\in N$. As
$k\notin V_n$, there is $m\in N$ with $k\le m$, and $k=m$ by minimality of $m$. As
$k\notin V_m$, there is $l\in N\setminus\{m\}$ with $k\le l$, and $k=l$ by minimality of $l$.
This contradicts $l\ne m$.

By compactness $K\subseteq V_{n_1}\cup\dots\cup V_{n_r}$ for some $n_1,\dots,n_r\in N$. Any
$m\in N$ different from all of them belongs to $K$ but to none of these sets, a contradiction.
$\blacksquare$
