---
name: Rigidity of compact subsets subject to a common bound
kind: general
concerns:
  properties: [metrizable, totally-path-disconnected, connected, locally-path-connected]
status: lean
lean: TopologyByExample.WeightedSets.constant
---
## Statement

Let $X$ be a [totally path disconnected](../properties/totally-path-disconnected.md)
metric space with a point $p$. Let $T$ be locally path connected and
suppose that $T$ is not the union of two disjoint nonempty open sets.
Let $F:T\to\mathcal K(X)$ be continuous for the
[Vietoris topology](weighted-sets-closed.md). If every $F(s)$ contains
$p$ and is [admissible](weighted-sets-closed.md) at a common height
$t$, then $F(a)=F(b)$ for all $a,b\in T$.

## Proof

For each $\varepsilon>0$, put $V=\{x:d(x,p)>\varepsilon\}$. The sets
$G_s=F(s)\cap V$ have cardinality at most $\max(t,0)/\varepsilon$.
For every open $U$, the condition that $G_s$ meets $U$ is open in
$s$, since it means that $F(s)$ meets $V\cap U$. For each $x\in V$,
the condition $x\in G_s$ is closed, since its failure means that
$F(s)\subseteq X\setminus\{x\}$. For $x\notin V$ the condition never holds.

By [rigidity of finite families](pathless-finite-families.md), $G_s$
is independent of $s$. Every $x\ne p$ lies in $V$ for some choice of
$\varepsilon$, while $p$ lies in every $F(s)$. $\blacksquare$
