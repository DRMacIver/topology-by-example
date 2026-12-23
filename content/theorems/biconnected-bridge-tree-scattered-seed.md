---
name: Bridge trees over scattered spaces are not homogeneous
kind: transfer
operator: biconnected-bridge-tree
conditions: [arg1.nonempty]
clauses:
  - [~arg1.scattered, ~result.homogeneous]
status: lean
lean: TopologyByExample.BiconnectedBridgeTree.not_homogeneousSpace_of_scattered
lean_proof: "fun _ ↦ TopologyByExample.BiconnectedBridgeTree.not_homogeneousSpace_of_scattered"
---
## Statement

The [ultrafilter bridge tree](../operators/biconnected-bridge-tree.md) over a nonempty
[scattered](../properties/scattered.md) space is not [homogeneous](../properties/homogeneous.md).

## Proof

Let $T=T(X)$ be the tree, with apices $a_n$, and let $\mathcal U$ be the free ultrafilter used in
the construction. The bridge $H$ consists of a point $e$ and countably many disjoint open rows
$Z\times\{n\}$, where $Z$ is the [punctured
fan](../spaces/punctured-knaster-kuratowski-fan/index.md). The neighbourhoods of $e=(p,\infty)$ are
given by a neighbourhood of the foot $p$ in $Z$ and a set of rows with index set in $\mathcal U$,
and $r_n=(q,n)$ is the marked point of row $n$, at height $1/4$. Points other than $e$ and the $r_n$
in the bridge attached at $w$ are called children of $w$.

A nonempty scattered space has an isolated point $x$. We claim that no sequence of points of
$T\setminus\{x\}$ converges to $x$. For $D\in\mathcal U$ let $O_D$ consist of $x$ and all points
reached from $x$ by successive passages to children, each at height less than $1/8$ in its row,
where the first child lies in a row with index in $D$. This set contains no apex. Its trace on $X$
is the open set $\{x\}$. Its inverse image in the bridge at one of its points is $e$ together with
the points at height less than $1/8$ in the rows indexed by $D$ or by $\mathbb N$, and its inverse
image in any other bridge is empty. Hence $O_D$ is an open neighbourhood of $x$.

Suppose that points $x_k\ne x$ converge to $x$. For large $k$ they lie in $O_{\mathbb N}$. Let $n_k$
be the index of the row containing the first child on the way from $x$ to $x_k$. If some value $m$
occurs infinitely often among the $n_k$, the neighbourhood $O_{\mathbb N\setminus\{m\}}$ misses
infinitely many terms. Otherwise the $n_k$ take infinitely many values. Split an infinite set of
these values into two infinite sets. One of them is not in $\mathcal U$, and with $D$ its complement
$O_D$ misses infinitely many terms. This proves the claim.

On the other hand, the leg of $Z$ through $p$ contains points at distinct positive rational heights
converging to $p$. Their copies in row $0$ of the bridge at $x$ are distinct points of $T$
converging to a point. No homeomorphism takes that point to $x$. $\blacksquare$
