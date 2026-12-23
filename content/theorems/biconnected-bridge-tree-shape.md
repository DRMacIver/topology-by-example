---
name: Connectedness of ultrafilter bridge trees
kind: transfer
operator: biconnected-bridge-tree
conditions: [arg1.nonempty]
clauses:
  - [result.connected]
  - [result.has-nontrivial-convergent-sequence]
status: lean
lean: TopologyByExample.BiconnectedBridgeTree.preconnectedSpace
lean_proof: "⟨TopologyByExample.BiconnectedBridgeTree.preconnectedSpace, TopologyByExample.BiconnectedBridgeTree.has_sequence⟩"
---
## Statement

The [ultrafilter bridge tree](../operators/biconnected-bridge-tree.md) over a nonempty space is
[connected](../properties/connected.md) and [has a nontrivial convergent
sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

Let $T=T(X)$ be the tree, with apices $a_n$, and let $\mathcal U$ be the free ultrafilter used in
the construction. The bridge $H$ consists of a point $e$ and countably many disjoint open rows
$Z\times\{n\}$, where $Z$ is the [punctured
fan](../spaces/punctured-knaster-kuratowski-fan/index.md). The neighbourhoods of $e=(p,\infty)$ are
given by a neighbourhood of the foot $p$ in $Z$ and a set of rows with index set in $\mathcal U$,
and $r_n=(q,n)$ is the marked point of row $n$, at height $1/4$.

*Connectedness.* Let $C$ be a clopen subset of $T$ containing a point $w$. Its inverse image under
the map attaching a bridge at $w$ is a clopen neighbourhood of $e$. It therefore contains $(p,n)$
for all $n$ in some member of $\mathcal U$. No clopen subset of $Z$ [separates the foot $p$ from the
point $q$ on the same leg](../spaces/punctured-knaster-kuratowski-fan/results/quasi-components.md),
so it also contains $r_n$ for these $n$. Thus $\{n:a_n\in C\}\in\mathcal U$ for every nonempty
clopen set $C$. Two members of $\mathcal U$ meet, so $T$ has no two disjoint nonempty clopen
subsets.

*A convergent sequence.* The leg of $Z$ through $p$ contains points at distinct positive rational
heights less than $1/4$ converging to $p$. For $x\in X$ the map attaching a bridge at $x$ is
continuous and injective, and it takes the copies of these points in row $0$ to a sequence of
distinct points with a limit. $\blacksquare$
