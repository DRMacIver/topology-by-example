---
name: Ultrafilter bridge trees are not radial
kind: transfer
operator: biconnected-bridge-tree
conditions: [arg1.nonempty]
clauses:
  - [~arg1.t1, ~result.radial]
status: lean
lean: TopologyByExample.BiconnectedBridgeTree.not_radial
lean_proof: "fun _ ↦ TopologyByExample.BiconnectedBridgeTree.not_radial"
---
## Statement

The [ultrafilter bridge tree](../operators/biconnected-bridge-tree.md) over a nonempty
[T₁](../properties/t1.md) space is not [radial](../properties/radial.md).

## Proof

Let $T=T(X)$ be the tree, with apices $a_n$, and let $\mathcal U$ be the free ultrafilter used in
the construction. The bridge $H$ consists of a point $e$ and countably many disjoint open rows
$Z\times\{n\}$, where $Z$ is the [punctured
fan](../spaces/punctured-knaster-kuratowski-fan/index.md). The neighbourhoods of $e=(p,\infty)$ are
given by a neighbourhood of the foot $p$ in $Z$ and a set of rows with index set in $\mathcal U$,
and $r_n=(q,n)$ is the marked point of row $n$, at height $1/4$.

Let $x\in X$. The map $j$ attaching a bridge at $x$ is a closed embedding. It is injective, and for
a closed set $C\subseteq H$ the trace of $j(C)$ on $X$ is empty or $\{x\}$, which is closed. The
inverse image of $j(C)$ under the map attaching a bridge at another point consists of some of the
marked points $e,r_0,r_1,\ldots$ of $H$, and is closed because the set of marked points is [closed and discrete](../spaces/bridge-tree-point/index.md).

Consequently $T$ contains a copy of the subspace $S=\{e\}\cup\{(p,n):n\in\mathbb N\}$ of $H$. In $S$
the points $s_n=(p,n)$ are isolated and the neighbourhoods of $e$ contain the $s_n$ with $n$ in some
member of $\mathcal U$. Radiality passes to subspaces, so it is enough to show that $S$ is not
radial. The point $e$ is in the closure of $\{s_n:n\in\mathbb N\}$. Suppose that a transfinite
sequence in this set converges to $e$. No value recurs cofinally, since $e$ has neighbourhoods
missing any given $s_n$. As there are countably many values, the sequence has countable cofinality,
and it has a subsequence of distinct terms $s_{n_0},s_{n_1},\ldots$ converging to $e$. One of the
disjoint sets $\{n_{2k}\}$ and $\{n_{2k+1}\}$ is not in $\mathcal U$, so its complement gives a
neighbourhood of $e$ missing infinitely many terms. This is a contradiction. $\blacksquare$
