---
name: 'Every $k$-cover has a $k$-subcover no larger than the compact-open tightness'
kind: general
concerns:
  properties: [countable-tightness, k-lindelof, completely-regular]
status: lean
lean: TopologyByExample.BranchHedgehog.subcover_le_tightness
---
## Statement

The compact-open topology on the space $C(X,Y)$ of continuous maps has as a
subbase the sets of all $f$ with $f[K]\subseteq U$, for $K\subseteq X$ compact
and $U\subseteq Y$ open.
The *tightness* $t(Z)$ of a space $Z$ is the least infinite cardinal $\kappa$ such
that whenever $z\in\overline A$ for some $A\subseteq Z$, there is $B\subseteq A$
with $|B|\leq\kappa$ and $z\in\overline B$.
A *$k$-subcover* of a [$k$-cover](../properties/k-lindelof.md) is a subfamily
which is itself a $k$-cover.

Let $X$ be [completely regular](../properties/completely-regular.md). Let $Y$ be a space
with a path $\gamma\colon[0,1]\to Y$ and an open set $V$ containing $\gamma(0)$ but
missing $\gamma(1)$. Then every $k$-cover of $X$ has a $k$-subcover of cardinality at most
$t(C(X,Y))$.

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
