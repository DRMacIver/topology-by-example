---
name: Finite-dimensional spaces with a σ-locally finite network are countably metacompact exactly when point closures are compact
kind: general
concerns:
  properties: [finite-dimensional, sigma-locally-finite-network, countably-metacompact, compact]
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.countablyMetacompact_iff_compact_point_closures
---
## Statement

A [finite-dimensional](../properties/finite-dimensional.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [countably metacompact](../properties/countably-metacompact.md) if and
only if every singleton has [compact](../properties/compact.md) closure.

## Proof

[Necessity](countably-metacompact-network-compact-point-closures.md)
holds in every dimension.

For sufficiency we may assume $X$ is $T_0$ by taking the
[Kolmogorov quotient](../operators/kolmogorov-quotient.md). Its open
sets correspond exactly to those of $X$, preserving covering dimension
and countable metacompactness. Each singleton closure in the quotient
is the image of a singleton closure in $X$. A subspace containing
exactly one representative of each class is homeomorphic to the
quotient, so it inherits a σ-locally finite network.

Write $\dim X\le d$ and fix a network $\bigcup_j\mathcal B_j$ with
each $\mathcal B_j$ locally finite. Given a countable open cover
$(U_n)$, put $G_n=\bigcup_{i\le n}U_i$ and call a set bounded if
it lies in some $G_n$.

We claim that for every nonempty $T\subseteq X$ there is a network
member $B$ meeting $T$ with $\overline{B\cap T}$ bounded. Suppose
otherwise. For each $B\in\mathcal B_j$ meeting $T$, there are infinitely
many closed points in
$$
\overline{B\cap T}\setminus G_j.
$$
Indeed this closed set is unbounded, and every point in it specialises
to a closed point there. To see this, take a minimal nonempty closed
subset of its compact singleton closure, using compactness and Zorn's
lemma. This subset is a singleton by the $T_0$ axiom. If there were only
finitely many such closed points, some $G_n$ would contain them all,
hence also the entire set.

Choose one of these points for each triple $(j,B,c)$ with
$0\le c\le d+1$, taking all the chosen points distinct. For this choice,
first restrict each triple to countably infinitely many candidates.
Each point belongs to only countably many lists, since the closures
of the members of each $\mathcal B_j$ are locally finite. Join two
triples if their lists intersect. Every vertex has countable degree,
so each component is countable. Within each component enumerate the
triples and choose a fresh point at each step.

Let $D_c$ be the set of chosen points of colour $c$. For fixed $j,c$
the points form a locally finite family of closed singletons. Further,
$G_n$ misses all points chosen at indices $j\ge n$, so each $D_c$ is
closed. The $d+2$ sets $D_c$ are pairwise disjoint. The open sets
$$
X\setminus\bigcup_{i\ne c}D_i
$$
cover $X$, and a shrinking witnessing the dimension bound gives open
sets $V_c\supseteq D_c$ with empty intersection. Yet each $V_c$ meets
$B\cap T$ whenever $B$ meets $T$, by the choice of its point of colour
$c$. Thus $V_c\cap T$ is open and dense in $T$ for every $c$.
Their finite intersection cannot be empty. This proves the claim.

Starting with $T=X$, choose $B\in\mathcal B_j$ as in the claim,
record the bounded closed set $\overline{B\cap T}$ at $(j,B)$ and
remove it from $T$. Continue transfinitely, taking intersections of
the remaining sets at limit stages. Each step uses a new pair $(j,B)$,
since the step removes all of $B$ still present. The process must
therefore exhaust $X$.

Let $C_n$ be the union of all recorded sets contained in $G_n$ with
$j\le n$. For each $j$ these sets lie in the respective closures of
members of $\mathcal B_j$, so their union is closed by local finiteness.
Hence $C_n$ is closed, and the $C_n$ increase to cover $X$. The sets
$U_n\setminus\bigcup_{i<n}C_i$ still cover, since a point remains in
the first $U_n$ containing it. They form a point-finite open refinement,
since every point belongs to some $C_i$. $\blacksquare$
