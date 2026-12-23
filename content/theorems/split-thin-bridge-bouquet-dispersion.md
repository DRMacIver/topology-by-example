---
name: Dispersion and category of split thin bridge bouquets
kind: transfer
operator: split-thin-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.biconnected]
  - [~arg1.totally-disconnected, result.has-countable-dispersion-set]
  - [~result.has-dispersion-point]
  - [~result.second-category]
status: lean
lean: TopologyByExample.SeqTreeBouquet.thin_dispersion
lean_proof: "⟨(TopologyByExample.SeqTreeBouquet.thin_dispersion X).1, (TopologyByExample.SeqTreeBouquet.thin_dispersion X).2.1, (TopologyByExample.SeqTreeBouquet.thin_dispersion X).2.2.1, not_not_intro (TopologyByExample.SeqTreeBouquet.thin_dispersion X).2.2.2⟩"
---
## Statement

The [split thin bridge bouquet](../operators/split-thin-bridge-bouquet.md) over a nonempty [totally disconnected](../properties/totally-disconnected.md) space is [biconnected](../properties/biconnected.md) and has a [countable dispersion set](../properties/has-countable-dispersion-set.md). The bouquet over any nonempty space $X$ has no [dispersion point](../properties/has-dispersion-point.md) and is [meagre](../properties/second-category.md).

## Proof

The model $Y$ of the bouquet is the [sequentially discrete thin bridge tree](../spaces/seq-thin-bridge-tree/index.md). It is [Hausdorff](../spaces/seq-thin-bridge-tree/t2.md), [paracompact](../spaces/seq-thin-bridge-tree/paracompact.md) and [connected](../spaces/seq-thin-bridge-tree/biconnected.md) with more than one point, and every subset of $P$ is closed. Let $\pi$ be the projection of the bouquet onto $Y$. We use the following fact about the global apexes $a_n$ of $Y$ and the free ultrafilter $\mathcal U$ on $\mathbb N$ from its construction. *If $C\subseteq Y$ is connected and has more than one point, then the set of all $n$ with $a_n\in C$ belongs to $\mathcal U$.*

*Proof of the fact.* The space $Y$ is a subspace of the tree $T$ that is built from copies of the bridge $M$ over a single base vertex, and it contains all global apexes. So it is enough to prove the fact for $T$. In $T$ each vertex $w$ carries a copy of $M$, which consists of $w$ and of copies of the space $E$ with indices $n\in\mathbb N$. In the copy with index $n$ one of the two marked points of $E$ is $a_n$, and the neighbourhoods of $w$ contain neighbourhoods of the other one for $\mathcal U$-many $n$. This is the structure used in the [proof for the uniform bridge tree](split-uniform-bridge-bouquet-dispersion.md), with $\mathbb N$ in place of $I$ and $E$ in place of the space $Z$ there. The base vertex has depth $0$ and is not an apex. The recursion for $f$ can give it any value, and we always choose $q_Z$. If both points $x$ and $y$ of $C$ have depth $0$, then one of them is an apex $a_j$, and the other is an apex or the base vertex. The function with $t_j=p_Z$ and $t_i=q_Z$ for $i\ne j$ then has the value $p_Z$ at $a_j$ and $q_Z$ at the other point, which is impossible as before. If one of the points has positive depth, the argument is the same as there, since $f=q_Z$ at all vertices of depth $0$.

*Biconnected.* The bouquet is the union of connected copies of $Y$ that share the points of $P\setminus\{p\}$, so it is connected. Let $y\in Y$. The fibre $\pi^{-1}(y)$ is $X$ if $y=p$, and it is a single point if $y\in P\setminus\{p\}$. If $y\notin P$, it has one point in each copy, and each of its points is isolated in it. So all fibres are totally disconnected if $X$ is. Let $X$ be totally disconnected, and let $C$ and $C'$ be connected subsets of the bouquet with more than one point. They are not contained in single fibres, so $\pi(C)$ and $\pi(C')$ are connected sets with more than one point. By the fact, $n$ can be chosen with $a_n\in\pi(C)\cap\pi(C')$ and $a_n\ne p$. Since $a_n$ is the only point of the bouquet with image $a_n$, it lies in $C\cap C'$. So the bouquet is not the union of two disjoint connected sets with more than one point.

*Countable dispersion set.* Let $X$ be totally disconnected, and let $C$ be a connected subset of the bouquet that misses the countable set $P\setminus\{p\}$. Then $\pi(C)$ misses this set too. By the fact, $\pi(C)$ has at most one point, because a set in $\mathcal U$ is infinite. So $C$ lies in one fibre and has at most one point.

*Dispersion point.* The space $Y$ has no [dispersion point](../spaces/seq-thin-bridge-tree/has-dispersion-point.md). Let $w$ be a point of the bouquet, and choose $x\in X$. The map $c_x$ of $Y$ onto the copy with index $x$ is an embedding. There is at most one $y\in Y$ with $c_x(y)=w$. Since neither this point nor any other point is a dispersion point of the connected space $Y$, there is a connected set $C\subseteq Y$ with more than one point such that $w\notin c_x(C)$. So $w$ is not a dispersion point.

*Category.* The map $\pi$ is open: the image of an open set $W$ is the union of the sets $c_x^{-1}(W)$, where $c_x$ maps $Y$ onto the copy with index $x$. Inverse images of nowhere dense sets under a continuous open map are nowhere dense. Since $Y$ is [meagre](../spaces/seq-thin-bridge-tree/second-category.md), so is the bouquet. $\blacksquare$
