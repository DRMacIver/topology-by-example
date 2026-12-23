---
name: Separation in loose amalgam bouquets
kind: transfer
operator: loose-amalgam-bouquet
clauses:
  - [~arg1.t1, result.t1]
  - [~arg1.t2, result.t2]
  - [~arg1.t2, ~arg1.paracompact, result.normal]
  - [~arg1.t2, ~arg1.paracompact, result.paracompact]
  - [~arg1.completely-normal, result.completely-normal]
  - [~result.completely-normal, arg1.completely-normal]
  - [~arg1.perfectly-normal, result.perfectly-normal]
  - [~result.perfectly-normal, arg1.perfectly-normal]
status: lean
lean: TopologyByExample.LiphamAmalgam.loose_separation
lean_proof: "TopologyByExample.LiphamAmalgam.loose_separation X"
---
## Statement

If $X$ is a [$T_1$](../properties/t1.md) or [Hausdorff](../properties/t2.md) space, then so is the [loose amalgam bouquet](../operators/loose-amalgam-bouquet.md) over $X$. The bouquet over a [paracompact](../properties/paracompact.md) Hausdorff space is paracompact and [normal](../properties/normal.md). The bouquet is [completely normal](../properties/completely-normal.md) or [perfectly normal](../properties/perfectly-normal.md) if and only if $X$ is.

## Proof

The model $Y$ of the bouquet is the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md). It is [completely metrizable](../spaces/cantor-tree-metric-amalgam/completely-metrizable.md), and every subset of its set of ports is closed. Let $P$ be this set of ports, let $p$ be the port that is replaced by $X$, and let $k_1$ be the port with the star neighbourhoods. The projection $\pi$ of the bouquet onto $Y$ is continuous. The topology of the bouquet is finer than that of the [sharp amalgam bouquet](../operators/sharp-amalgam-bouquet.md), and the two differ only at $k_1$.

*$T_1$ and Hausdorff spaces.* It suffices to separate points in the sharp topology. Two points with different images in $Y$ are separated by inverse images under $\pi$ of disjoint open sets. Two points over the same $y\in Y\setminus P$ lie in the open parts of different copies. For two points of $X$, take neighbourhoods $V\cup(V\times(U\setminus P))$ and $V'\cup(V'\times(U\setminus P))$, where $V$ and $V'$ are open sets of $X$ that separate the points as the property in question requires.

*Closed neighbourhoods of $k_1$.* We show that every open $W\ni k_1$ contains a closed neighbourhood of $k_1$. Let $D$ be a closed neighbourhood of $k_1$ in $Y$ with $D\cap P=\{k_1\}$. For each $x\in X$ choose a closed neighbourhood $D_x\subseteq D$ of $k_1$ in $Y$ whose image in the copy with index $x$ lies in $W$. The set $F$ that consists of $k_1$ and of the points over $D_x\setminus P$ in the copy with index $x$, for all $x\in X$, is a neighbourhood of $k_1$ contained in $W$. It is closed: its trace on the open part of each copy is closed there, and the open set $\pi^{-1}(Y\setminus D)$, which contains all points of $X\cup(P\setminus\{p,k_1\})$, does not meet it.

*Paracompact spaces.* Let $X$ be paracompact and Hausdorff. The argument for paracompact spaces in the [proof for the norm-shell bouquet](norm-shell-bouquet-separation.md) uses only that the model is paracompact and Hausdorff, that all subsets of $P$ are closed, that $\pi$ is continuous, and that every neighbourhood of a point of $P\setminus\{p\}$ contains a closed one. So the bouquet is paracompact. It is Hausdorff, and therefore normal.

*Completely normal and perfectly normal spaces.* The [proof for the sharp tilted sheet bouquet](sharp-tilted-sheet-bouquet-coverings.md) uses only that the model is metrizable and that $P$ is closed and discrete in it. The special neighbourhoods of $k_1$ matter at one place. If $H$ and $K$ are separated and $k_1\in H$, then the set $\pi^{-1}(O_{k_1})$ is replaced by the interior of a closed neighbourhood of $k_1$ that does not meet $K$. All other sets in that proof are open or closed here for the same reasons as there. $\blacksquare$
