---
name: ω-Rothberger selection with countably many exceptions
kind: general
concerns:
  properties:
  - omega-rothberger
status: lean
lean: TopologyByExample.CoverGames.omegaRothberger_of_countable_exceptions
---
## Statement

Let $X$ be a space. Suppose that for every sequence $(\mathcal U_n)_{n\in\mathbb N}$
of $\omega$-covers of $X$ and every countable $A\subseteq X$ there are
$V_n\in\mathcal U_n$ and a countable $E\subseteq X$ such that every point of
$A\cup(X\setminus E)$ belongs to $V_n$ for all sufficiently large $n$. Then $X$ is
[ω-Rothberger](../properties/omega-rothberger.md).

## Proof

Index a given sequence of $\omega$-covers as $\mathcal U_{j,n}$ with
$j,n\in\mathbb N$. For $j=0,1,\dots$ in turn, apply the hypothesis to the sequence
$(\mathcal U_{j,n})_n$ and the countable set $A_j=\bigcup_{i<j}E_i$. This gives
$V_{j,n}\in\mathcal U_{j,n}$ and a countable set $E_j$.

Let $x\in X$. If $x\in E_i$ for some $i$, then $x\in A_j$ for all $j>i$. Otherwise
$x\notin E_j$ for every $j$. In both cases, for all sufficiently large $j$, the point
$x$ belongs to $V_{j,n}$ for all sufficiently large $n$.

Let $F\subseteq X$ be finite. Some $j$ is large enough for every point of $F$, and then
some $n$ satisfies $F\subseteq V_{j,n}$. Thus the sets $V_{j,n}$ form an
$\omega$-cover. $\blacksquare$
