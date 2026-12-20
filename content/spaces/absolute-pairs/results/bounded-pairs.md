---
name: A compact set contains only finitely many pairs
order: 2
status: lean
lean: TopologyByExample.AbsolutePairs.bounded_pairs
---
## Statement

For every compact $A\subseteq X$ there is an $m\in\mathbb N$ such
that $P_n\in A$ implies $n\le m$.

## Proof

*The projected sequences.* Suppose $A$ contains infinitely many
pairs. Since $K$ is compact metrizable, there are strictly increasing
indices $n_j$ with $P_{n_j}\in A$ such that $y_{n_j,0}$ converges
to some $x\in K$. The sequence $y_{n_j,1}$ converges to $x$ as
well, since the two terms agree on their first $n_j$ coordinates.

*Separating the endpoints.* Put
$$
S_b=\{y_{n_j,b}:j\in\mathbb N\}\setminus\{x\}
\quad(b=0,1).
$$
These sets are disjoint. The closure of $S_b$ lies in
$S_b\cup\{x\}$ since the latter is a convergent sequence together
with its limit, hence compact and closed in $K$. Thus neither set
meets the closure of the other. The metrizable space $K$ is
[perfectly normal](../../../theorems/metrizable-implies-perfectly-normal.md),
hence [completely normal](../../../theorems/perfectly-normal-implies-completely-normal.md).
Choose disjoint open sets $V_0,V_1$ with $S_b\subseteq V_b$.

The set $H=\overline{q^{-1}(V_0)}$ is clopen because $C$ is
[extremally disconnected](../../../theorems/iliadis-absolute-separation.md).
It misses the open set $q^{-1}(V_1)$. At most one projected endpoint
equals $x$, so for all sufficiently large $j$ we have
$z_{n_j,0}\in H$ and $z_{n_j,1}\notin H$.

*Neighbourhoods in $X$.* Fix $p\in X$. At most one element of $p$
projects to $x$. Choose $G$ from $H,C\setminus H$ to contain that
element if it exists. Separate the finite set $q[p]\setminus\{x\}$
from $x$ by disjoint open sets $V,W$ in $K$ with $x\in W$.
Then $[G\cup q^{-1}(V)]$ is a neighbourhood of $p$. Eventually
both projected endpoints of $P_{n_j}$ belong to $W$ and just one
endpoint belongs to $G$. Thus the neighbourhood misses $P_{n_j}$
for all sufficiently large $j$.

Finitely many such neighbourhoods cover $A$ by compactness.
Their union still misses all sufficiently late $P_{n_j}$,
a contradiction. $\blacksquare$
