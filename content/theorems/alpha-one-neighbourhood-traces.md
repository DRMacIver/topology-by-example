---
name: Countably based traces of neighbourhoods imply the $\alpha_1$ property
kind: general
concerns:
  properties: [alpha-1, first-countable]
status: lean
lean: TopologyByExample.FrechetJoin.alpha_of_traces
---
## Statement

Suppose that for every countable $C\subseteq X$ and every $x\in X$
the traces on $C$ of neighbourhoods of $x$ have a countable base.
This means some countable collection of traces supplies a subset
of every trace.
Then $X$ is an [$\alpha_1$-space](../properties/alpha-1.md).

## Proof

Let the countably infinite sets $C_n$ converge to $x$, so each
neighbourhood of $x$ misses only finitely many points of each $C_n$.
Take a decreasing base $B_n$ of traces on $C=\bigcup_n C_n$.
The set $\bigcup_n(C_n\cap B_n)$ contains all but finitely many
points of each $C_n$. Outside $B_j$ only the terms with $n<j$
can contribute, and each contributes finitely many points.
Thus the union converges to $x$. $\blacksquare$
