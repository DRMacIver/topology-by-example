---
name: 'The rigid clopen refinement of Baire space has $2^{\mathfrak c}$ dense strongly Choquet subspaces with no common open pieces'
kind: general
concerns:
  properties: [rigid, strongly-choquet, projectively-menger, extremally-disconnected, countable-pi-weight, nodec]
status: lean
lean: TopologyByExample.RigidTraces.maximal_family
---
## Statement

The [rigid clopen refinement of Baire space](../spaces/rigid-traces/index.md)
has a family of $2^{\mathfrak c}$ dense
[strongly Choquet](../properties/strongly-choquet.md) subspaces,
all containing one fixed dense $G_\delta$ set
of the refinement, such that no two have
homeomorphic nonempty open subspaces. Each is [rigid](../properties/rigid.md)
and fails [projective Menger selection](../properties/projectively-menger.md).
Their topological sum is also rigid.

## Proof

In ordinary Baire space $P$, let $G$ consist of the branches taking
the value zero infinitely often. For each $n$ the condition that
some coordinate at or beyond $n$ be zero defines a dense open set,
so $G$ is dense $G_\delta$ and residual. It remains dense
$G_\delta$ in the refinement because every nonempty refined open
set contains a nonempty ordinary open set.

Fix a pairing function on $\mathbb N$. For each $a\in P$, define
$x_a(\langle i,j\rangle)=a(i)+1$ and let $D_a$ be the set of
branches eventually equal to $x_a$. Each $D_a$ is dense in $P$ since
any finite prefix can be used. The $D_a$ are disjoint from $G$ and
pairwise disjoint, since one differing coordinate of $a$ is repeated
infinitely often.

For every $A\subseteq P$ use the subspace
$$
S_A=G\cup\bigcup_{a\in A}D_a.
$$
These spaces are strongly Choquet by the
[category test](strong-choquet-clopen-traces.md) since their ordinary
complements are meagre. Each contains $G$, so it is dense in $P$ and in
the refinement, and it is [rigid](rigid-clopen-traces.md). The symmetric difference of two distinct
choices contains a whole $D_a$. This proves the assertion on
[open pieces](rigid-traces-open-pieces.md) and
[the sum](rigid-traces-sum.md).

Finally, reading just the even coordinates maps each $S_A$
continuously onto ordinary Baire space. Any branch can be filled
out with zeros at odd coordinates to give a preimage in $G$.
Baire space [fails the Menger property](../spaces/rigid-traces/projectively-menger.md). $\blacksquare$
