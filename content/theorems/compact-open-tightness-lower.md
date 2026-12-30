---
name: 'Compact-open tightness bounds the size of $k$-subcovers'
kind: general
concerns:
  properties: [countable-tightness, k-lindelof, completely-regular]
status: lean
lean: TopologyByExample.BranchHedgehog.subcover_le_tightness
---
## Statement

Suppose $X$ is [completely regular](../properties/completely-regular.md).
Let $Y$ admit a path $\gamma\colon[0,1]\to Y$ and an open
set $V$ containing $\gamma(0)$ but missing $\gamma(1)$.
Give $C(X,Y)$ the compact-open topology and let
$\kappa=t(C(X,Y))$, with tightness taken to be at least
$\aleph_0$.

Every [$k$-cover](../properties/k-lindelof.md) of $X$ has
a $k$-subcover of cardinality at most $\kappa$.

## Proof

Fix a $k$-cover $\mathcal U$. Let $S$ consist of the continuous
maps $X\to Y$ equal to $\gamma(1)$ off some $U\in\mathcal U$.
The constant map with value $\gamma(0)$ lies in the closure
of $S$. Indeed, it suffices to match the constant on any
given compact set $K$, since the union of finitely many
compact sets is compact.

Take $U\in\mathcal U$ containing $K$. Complete regularity
gives a continuous $f\colon X\to[0,1]$ equal to zero on $K$
and one outside $U$. For instance, apply the canonical map
to the Stone–Čech compactification. It induces the topology
of $X$, so $U$ is the preimage of an open set. In the compact
Hausdorff target separate the compact image of $K$ from the
complement of this open set by Urysohn's lemma and pull the
function back. Now $\gamma\circ f$ is the required member
of $S$.

Choose $T\subseteq S$ of size at most $\kappa$ with the
constant map still in its closure. For each $g\in T$ retain
a witnessing $U_g\in\mathcal U$. Given compact $K$, some
$g\in T$ maps $K$ into $V$ by the closure condition. Since
$\gamma(1)\notin V$, this gives $K\subseteq U_g$.
$\blacksquare$
