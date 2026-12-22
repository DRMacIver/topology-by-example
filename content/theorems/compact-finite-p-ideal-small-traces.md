---
name: 'A $P$-ideal from small cofinal families of compact traces'
kind: general
concerns:
  properties: [k1-space, lindelof, compact]
status: lean
lean: TopologyByExample.CoverGames.compactFinite.directed_of_small_traces
---
## Statement

Let $X$ be [compactly coherent](../properties/k1-space.md) and
[Lindelöf](../properties/lindelof.md). Suppose that for each countable
$Y\subseteq X$ there is a family $(K_i)_{i\in I}$ of compact subsets
of $X$ with $|I|<\mathfrak b$, where $\mathfrak b$ is the
[bounding number](../axioms/bounding-number-aleph-one.md), such that
for every compact $K\subseteq X$ some $i\in I$ satisfies $Y\cap K\subseteq K_i$.

Then the compact-finite sets form a
[$P$-ideal](compact-finite-p-ideal-dichotomy.md).
That is, given sets $D_n$ that each meet every compact set in a finite
set, there is such a set $D$ with $D_n\setminus D$ finite for every $n$.

## Proof

By the [local finiteness argument](compact-finite-p-ideal-dichotomy.md)
each $D_n$ is countable. Write $Y=\bigcup_n D_n$ as the union of an
increasing sequence of finite sets $E_m$. Take $(K_i)_{i\in I}$ as in
the hypothesis for this $Y$.

For each $i$ choose $f_i\colon\mathbb N\to\mathbb N$ with
$D_n\cap K_i\subseteq E_{f_i(n)}$ for all $n$. This is possible since
each intersection is finite. As $|I|<\mathfrak b$, some
$g\colon\mathbb N\to\mathbb N$ eventually dominates every $f_i$. Put
$$
D=\bigcup_{n\in\mathbb N}(D_n\setminus E_{g(n)}).
$$
Each $D_n\setminus D$ is contained in the finite set $E_{g(n)}$.

For compact $K$ choose $i$ with $Y\cap K\subseteq K_i$. For all
sufficiently large $n$ we have
$$
D_n\cap K\subseteq D_n\cap K_i\subseteq E_{f_i(n)}\subseteq E_{g(n)}.
$$
Only finitely many terms in the union defining $D$ can meet $K$,
each in a finite set. Thus $D$ is compact-finite. $\blacksquare$
