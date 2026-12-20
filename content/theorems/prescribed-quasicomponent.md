---
name: Prescribing a quasicomponent in a perfectly normal Hausdorff space
kind: general
concerns:
  properties: [perfectly-normal, t2, scattered, connected-quasicomponents, totally-separated]
status: lean
lean: TopologyByExample.exists_prescribed_quasicomponent
---
## Statement

Every [perfectly normal](../properties/perfectly-normal.md)
[Hausdorff](../properties/t2.md) space $S$ embeds as a closed subspace
of a perfectly normal Hausdorff space $Y$ such that the
[quasicomponent](../properties/connected-quasicomponents.md) of each
$x\in S$ is $S$, and that of each $y\in Y\setminus S$ is $\{y\}$.
If $S$ is [scattered](../properties/scattered.md), $Y$ can be taken
scattered.

## Proof

Use the [scattered rank space](../spaces/scattered-rank-single-quotient/index.md)
$X$ before taking any quotient. Its disjoint closed fibres $A=F_0$ and
$B=F_1$ have [no clopen separator](scattered-rank-fibres-inseparable.md).

For each ordered pair $(s,t)\in S^2$, adjoin to $S$ a separate copy
of $X\setminus(A\cup B)$. Let $j_{st}$ map $X$ to the resulting set $Y$
by sending $A$ to $s$, $B$ to $t$ and all remaining points to their
copies for this pair. A set in $Y$ is open exactly when its intersection with $S$
and all its inverse images by the maps $j_{st}$ are open in the respective
spaces. The same test holds for closedness.

A closed subset of $S$ is closed in $Y$, since it pulls back to one
of $\varnothing,A,B,A\cup B$ in each copy. Thus $S$ is closed with
its original topology. All singletons outside $S$ are closed too, so
$Y$ is $T_1$.

For closed $H\subseteq Y$ take a continuous $u:S\to[0,1]$ vanishing
exactly on $H\cap S$. In each copy use the
[two-value lemma](zero-set-two-values.md) to find a continuous
$u_{st}:X\to[0,1]$ with zero set $j_{st}^{-1}(H)$, equal to $u(s)$
on $A$ and $u(t)$ on $B$. This applies since $X$ is
[perfectly normal](../spaces/scattered-rank-single-quotient/perfectly-normal.md).
These functions agree on all identified points. They therefore define
a function on $Y$ continuous by the open set test, with zero set $H$.
This gives perfect normality, and with $T_1$ gives Hausdorffness.

A clopen in $Y$ distinguishing $s,t\in S$ would pull back under $j_{st}$ to
a clopen distinguishing $A,B$. At a point outside $S$, any open
neighbourhood pulls back to a neighbourhood in one copy. There is a
[clopen neighbourhood](../spaces/scattered-rank-single-quotient/t2.md)
inside it missing $A\cup B$. Its image is clopen since all other inverse
images and the intersection with $S$ are empty. Such clopens separate the
point from $S$ and, by starting with the complement of any other singleton,
from every other point. This proves both claims about quasicomponents.

Finally each added copy of $X\setminus(A\cup B)$ is open with its
own topology by the open set test. A subset meeting one of these
copies has an isolated point in it by
taking a centred clopen generator about a point of least rank in that
intersection.
For nonempty subsets contained in $S$ use scatteredness of $S$ when
assumed. $\blacksquare$
