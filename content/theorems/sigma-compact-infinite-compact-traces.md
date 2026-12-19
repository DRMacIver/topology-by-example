---
name: Infinite subsequences in compact sets in a σ-compact space
kind: general
concerns:
  properties: [sigma-compact, compact]
status: lean
lean: TopologyByExample.CoverGames.compactTraces.tall_sigmaCompact
---
## Statement

Let $X$ be [σ-compact](../properties/sigma-compact.md) and let $B\subseteq X$
be such that each open cover of $X$ has a finite subfamily covering $B$.
For every sequence $(x_i)$ in $B$ and every infinite $S\subseteq\mathbb N$,
some [compact](../properties/compact.md) subset of $X$ contains $x_i$ for
infinitely many $i\in S$.

## Proof

Write $X=\bigcup_n K_n$ with each $K_n$ compact. Suppose the conclusion
fails and put $S_0=S$. Given an infinite $S_n\subseteq S$, choose an open
set $U_n$ containing $K_n$ that misses $x_i$ for infinitely many $i\in S_n$.
Indeed, without such a choice the set
$$K_n\cup\{x_i\mid i\in S_n\}$$
would be compact. Finitely many members of any open cover would cover
$K_n$, and their union would leave only finitely many terms to cover.

Take $S_{n+1}=\{i\in S_n\mid x_i\notin U_n\}$. This gives an open
cover $(U_n)$ of $X$. Yet for each $n$ every term indexed by $S_{n+1}$
lies outside $U_0\cup\cdots\cup U_n$, contrary to the assumption on $B$.
$\blacksquare$
