---
name: Dispersion and category of split thin rim bouquets
kind: transfer
operator: split-thin-rim-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.biconnected]
  - [~arg1.totally-disconnected, result.has-countable-dispersion-set]
  - [~result.has-dispersion-point]
  - [result.second-category]
status: lean
lean: TopologyByExample.SeqTreeBouquet.rim_dispersion
lean_proof: "TopologyByExample.SeqTreeBouquet.rim_dispersion X"
---
## Statement

The [split thin rim bouquet](../operators/split-thin-rim-bouquet.md) over a nonempty [totally disconnected](../properties/totally-disconnected.md) space is [biconnected](../properties/biconnected.md) and has a [countable dispersion set](../properties/has-countable-dispersion-set.md). The bouquet over any nonempty space $X$ has no [dispersion point](../properties/has-dispersion-point.md) and is of the [second category](../properties/second-category.md).

## Proof

The model $Y$ of the bouquet is the [sequentially discrete thin rim tree](../spaces/seq-thin-rim-tree/index.md). It is [Hausdorff](../spaces/seq-thin-rim-tree/t2.md), [paracompact](../spaces/seq-thin-rim-tree/paracompact.md) and [connected](../spaces/seq-thin-rim-tree/biconnected.md) with more than one point, and every subset of $P$ is closed. Let $\pi$ be the projection of the bouquet onto $Y$. We use the following fact about the global apexes $a_n$ of $Y$ and the free ultrafilter $\mathcal U$ on $\mathbb N$ from its construction. *If $C\subseteq Y$ is connected and has more than one point, then the set of all $n$ with $a_n\in C$ belongs to $\mathcal U$.*

*Proof of the fact.* The space $Y$ is a subspace of the tree $T$ of bridges over a regular totally disconnected space $B$, and it contains all global apexes. So it is enough to prove the fact for $T$. The tree has the structure described in the [proof for the thin bridge tree](split-thin-bridge-bouquet-dispersion.md), except that its vertices of depth $0$ are the points of $B$ and the global apexes. Suppose that a connected set $C$ with more than one point misses the apexes $a_n$ with $n\in D$ for some $D\in\mathcal U$. Let the recursion for $f$ give all points of $B$ the value $q_Z$, as it gives it to the base vertex there. The argument then shows that $C$ does not contain two different points of which at least one lies outside $B$. So $C\subseteq B$, which is impossible because $B$ is totally disconnected.

*Biconnected.* The bouquet is the union of connected copies of $Y$ that share the points of $P\setminus\{p\}$, so it is connected. Let $y\in Y$. The fibre $\pi^{-1}(y)$ is $X$ if $y=p$, and it is a single point if $y\in P\setminus\{p\}$. If $y\notin P$, it has one point in each copy, and each of its points is isolated in it. So all fibres are totally disconnected if $X$ is. Let $X$ be totally disconnected, and let $C$ and $C'$ be connected subsets of the bouquet with more than one point. They are not contained in single fibres, so $\pi(C)$ and $\pi(C')$ are connected sets with more than one point. By the fact, $n$ can be chosen with $a_n\in\pi(C)\cap\pi(C')$ and $a_n\ne p$. Since $a_n$ is the only point of the bouquet with image $a_n$, it lies in $C\cap C'$. So the bouquet is not the union of two disjoint connected sets with more than one point.

*Countable dispersion set.* Let $X$ be totally disconnected, and let $C$ be a connected subset of the bouquet that misses the countable set $P\setminus\{p\}$. Then $\pi(C)$ misses this set too. By the fact, $\pi(C)$ has at most one point, because a set in $\mathcal U$ is infinite. So $C$ lies in one fibre and has at most one point.

*Dispersion point.* The space $Y$ has no [dispersion point](../spaces/seq-thin-rim-tree/has-dispersion-point.md). Let $w$ be a point of the bouquet, and choose $x\in X$. The map $c_x$ of $Y$ onto the copy with index $x$ is an embedding. There is at most one $y\in Y$ with $c_x(y)=w$. Since neither this point nor any other point is a dispersion point of the connected space $Y$, there is a connected set $C\subseteq Y$ with more than one point such that $w\notin c_x(C)$. So $w$ is not a dispersion point.

*Category.* The space $Y$ is [of the second category](../spaces/seq-thin-rim-tree/second-category.md). The set $P$ is closed, and it is nowhere dense: a point in its interior would be isolated in $Y$, because all subsets of $P$ are closed, but a connected $T_1$ space with more than one point has no isolated point. So $Y\setminus P$ is not a countable union of nowhere dense sets. The bouquet contains $Y\setminus P$ as an open subspace, so it is of the second category as well. $\blacksquare$
