---
name: 'Counting traces on successive discrete layers'
kind: general
concerns:
  properties: [weakly-sigma-discrete, countable]
status: lean
lean: TopologyByExample.WeaklySigmaDiscreteSpace.countable_traces
---
## Statement

Let $X$ be [weakly σ-discrete](../properties/weakly-sigma-discrete.md)
and let $\mathcal V$ be a family of subsets of $X$. Write $S'$ for
the nonisolated points of a subspace $S$.

Suppose that for every closed $S$, if $S'\cap V$ is
[countable](../properties/countable.md) for every $V\in\mathcal V$,
then $S\cap V$ is countable for every $V\in\mathcal V$.
Every member of $\mathcal V$ is then countable.

## Proof

Take discrete subspaces $D_n$ covering $X$ with each initial segment
$F_n=\bigcup_{i<n}D_i$ closed. Every point of $F_{n+1}\setminus F_n$
is isolated in $F_{n+1}$. Indeed it has a neighbourhood missing $F_n$
and meeting $D_n$ in just that point. Thus $F_{n+1}'\subseteq F_n$.

Starting with $F_0=\varnothing$, the stated implication gives
countability of all $F_n\cap V$ by induction on $n$. For fixed $V$
these sets cover $V$. $\blacksquare$
