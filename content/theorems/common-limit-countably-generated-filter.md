---
name: Following a countably generated filter by a curve
kind: general
concerns: {properties: [path-connected]}
status: lean
lean: TopologyByExample.CommonLimit.exists_curve_of_filter
---
## Statement

Let $\mathcal F$ be a countably generated filter on a space $X$.
Suppose every member of $\mathcal F$ contains a nonempty
[path connected](../properties/path-connected.md) member of $\mathcal F$.
There exists a continuous $g:\mathbb R\to X$ eventually in each
member of $\mathcal F$ as the argument tends to $+\infty$.

## Proof

Choose a decreasing countable basis $B_0,B_1,\ldots$ for $\mathcal F$.
Take a nonempty path connected member $V_0\subseteq B_0$. Recursively
choose a nonempty path connected member $V_{n+1}\subseteq V_n\cap B_{n+1}$.
The $V_n$ still form a basis.

Choose $x_n\in V_n$ and a path from $x_n$ to $x_{n+1}$ inside $V_n$.
[Concatenate](path-sequence-limit.md) these paths on successive unit
intervals, extending constantly to negative arguments. For every $n$
the resulting curve stays in $V_n$ from time $n$ onwards. $\blacksquare$
