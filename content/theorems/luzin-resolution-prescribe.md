---
name: 'Prescribing singleton components where local second countability fails'
kind: general
axioms: [exists-luzin-set]
concerns:
  properties: [locally-second-countable, second-countable, connected, totally-disconnected]
status: lean
lean: TopologyByExample.LuzinResolution.Components.prescribe
---
## Statement

For any space $X$, let $L(X)$ consist of the points with no
[second countable](../properties/second-countable.md)
neighbourhood. Define $S(X)$ to be the subspace of points whose
connected component in $L(X)$ is a singleton.

Assume the [existence of a Luzin set](../axioms/exists-luzin-set.md).
For every nonempty compact nowhere dense $K\subseteq(-1,1)$
there is an uncountable set $E\subseteq[-1,1]$ satisfying the
[Luzin condition](luzin-resolution-sites.md) such that in the
[resolved prism](resolved-prism.md) $X_E$, the subspace $S(X_E)$
is homeomorphic to $K$.

## Proof

First construct an open set $U\subseteq(-1,1)$ disjoint from $K$
such that the singleton components of $\overline U$ are precisely
the points of $K$.

List the members of a countable basis of the line that meet $K$.
In the $n$th member choose $q_n\in(-1,1)\setminus K$ so that
$d_n=\operatorname{dist}(q_n,K)>0$ and $4d_{n+1}<d_n$.
This is possible recursively by nowhere density. The $q_n$
accumulate on all of $K$. Choose an open interval $B_n$ about
$q_n$ inside $(-1,1)$ on which
$$
d_n/2<\operatorname{dist}(t,K)<3d_n/2,
$$
and put $U=\bigcup_n B_n$.

Every point of $\overline U\setminus K$ belongs to some
$\overline{B_n}$, since the intervals are locally finite outside
$K$. Thus its component contains a nondegenerate interval.
On the other hand, distance to $K$ on $\overline U$ misses the
gaps $(3d_{n+1}/2,d_n/2)$ arbitrarily close to zero. No connected
subset can meet both $K$ and its complement. Every connected
subset of $K$ is a singleton or empty, since any nondegenerate
interval in $K$ would contradict nowhere density.

Now take $E\subseteq U$ satisfying the Luzin condition and meeting
every nonempty open subset of $U$ in an uncountable set, by the
[placement theorem](luzin-resolution-placement.md).
Then $L(X_E)$ is the
[inverse image of the axis over $\overline U$](resolved-prism-local-countability-locus.md).
Above a point of $\overline U\setminus K$ the entire inverse image
of a nondegenerate closed interval through the point is
[connected](resolved-prism-axis.md). Over $K$ all fibres are
singletons, since $E\subseteq U$. A connected subset containing
one of those points must project to a singleton, hence be a singleton.
This identifies $S(X_E)$ with the inverse image of the axis over
$K$. The restriction of $t$ is a continuous bijection from a
compact space to the Hausdorff space $K$, hence a homeomorphism.
$\blacksquare$
