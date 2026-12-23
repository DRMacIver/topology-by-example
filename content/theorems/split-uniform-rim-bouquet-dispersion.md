---
name: Dispersion and category of split uniform rim bouquets
kind: transfer
operator: split-uniform-rim-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.biconnected]
  - [~result.has-countable-dispersion-set]
  - [result.second-category]
status: lean
lean: TopologyByExample.SeqTreeBouquet.rich_dispersion
lean_proof: "TopologyByExample.SeqTreeBouquet.rich_dispersion X"
---
## Statement

The [split uniform rim bouquet](../operators/split-uniform-rim-bouquet.md) over a nonempty [totally disconnected](../properties/totally-disconnected.md) space is [biconnected](../properties/biconnected.md). The bouquet over any nonempty space $X$ has no [countable dispersion set](../properties/has-countable-dispersion-set.md) and is of the [second category](../properties/second-category.md).

## Proof

The model $Y$ of the bouquet is the [Baire sequentially discrete uniform bridge tree](../spaces/seq-uniform-bridge-tree-baire/index.md). It is [Hausdorff](../spaces/seq-uniform-bridge-tree-baire/t2.md), [paracompact](../spaces/seq-uniform-bridge-tree-baire/paracompact.md) and [connected](../spaces/seq-uniform-bridge-tree-baire/biconnected.md) with more than one point, and every subset of $P$ is closed. Let $\pi$ be the projection of the bouquet onto $Y$. We use the following fact about the global apexes $a_i$ of $Y$ and the free ultrafilter $\mathcal U$ on $I$ from its construction. *If $C\subseteq Y$ is connected and has more than one point, then the set of all $i$ with $a_i\in C$ belongs to $\mathcal U$.*

*Proof of the fact.* The space $Y$ is obtained from the [sequentially discrete uniform bridge tree](../spaces/seq-uniform-bridge-tree/index.md) $T$ and a totally disconnected space $R$ by identifying each point $r_n$ of the closed discrete rim of $R$ with an apex $a_{i_n}$. The two parts are closed. Suppose that the set $D$ of all $i$ with $a_i\notin C$ belongs to $\mathcal U$. Since $\mathcal U$ contains the complement of every countable set, the set $D'$ of all $i\in D$ that are different from every $i_n$ belongs to $\mathcal U$. As in the [proof for $T$](split-uniform-bridge-bouquet-dispersion.md), there is a continuous function $f$ on $T\setminus\{a_i:i\in D'\}$ with values in the rim such that $f(a_{i_n})=r_n$ and $f(a_i)=r_0$ for all other $i\notin D'$. Together with the identity of $R$ it gives a continuous map of $Y\setminus\{a_i:i\in D'\}$ to $R$. The image of $C$ is connected, so it is a single point $r$. If $r$ is not in the rim, then $C$ misses $T$, and $C=\{r\}$. If $r$ is in the rim, then $C\subseteq T$, and the fact for $T$ applies.

*Biconnected.* The bouquet is the union of connected copies of $Y$ that share the points of $P\setminus\{p\}$, so it is connected. Let $y\in Y$. The fibre $\pi^{-1}(y)$ is $X$ if $y=p$, and it is a single point if $y\in P\setminus\{p\}$. If $y\notin P$, it has one point in each copy, and each of its points is isolated in it. So all fibres are totally disconnected if $X$ is. Let $X$ be totally disconnected, and let $C$ and $C'$ be connected subsets of the bouquet with more than one point. They are not contained in single fibres, so $\pi(C)$ and $\pi(C')$ are connected sets with more than one point. By the fact, $i$ can be chosen with $a_i\in\pi(C)\cap\pi(C')$ and $a_i\ne p$. Since $a_i$ is the only point of the bouquet with image $a_i$, it lies in $C\cap C'$. So the bouquet is not the union of two disjoint connected sets with more than one point.

*Countable dispersion sets.* A countable dispersion set of the bouquet would meet a copy of $Y$ in a countable dispersion set of this copy, and $Y$ [has none](../spaces/seq-uniform-bridge-tree-baire/has-countable-dispersion-set.md).

*Category.* The space $Y$ is [of the second category](../spaces/seq-uniform-bridge-tree-baire/second-category.md). The set $P$ is closed, and it is nowhere dense: a point in its interior would be isolated in $Y$, because all subsets of $P$ are closed, but a connected $T_1$ space with more than one point has no isolated point. So $Y\setminus P$ is not a countable union of nowhere dense sets. The bouquet contains $Y\setminus P$ as an open subspace, so it is of the second category as well. $\blacksquare$
