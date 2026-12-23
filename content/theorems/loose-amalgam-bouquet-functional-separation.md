---
name: Functions, normality and semiregularity in loose amalgam bouquets
kind: transfer
operator: loose-amalgam-bouquet
clauses:
  - [~arg1.functionally-hausdorff, result.functionally-hausdorff]
  - [~result.functionally-hausdorff, arg1.functionally-hausdorff]
  - [~result.normal, arg1.normal]
  - [~result.paracompact, arg1.paracompact]
  - [result.semiregular]
status: lean
lean: TopologyByExample.LiphamAmalgam.loose_transfers
lean_proof: "TopologyByExample.LiphamAmalgam.loose_transfers X"
---
## Statement

The [loose amalgam bouquet](../operators/loose-amalgam-bouquet.md) over a space $X$ is [functionally Hausdorff](../properties/functionally-hausdorff.md) if and only if $X$ is. If the bouquet is [normal](../properties/normal.md) or [paracompact](../properties/paracompact.md), then so is $X$. The bouquet is [semiregular](../properties/semiregular.md) for every $X$.

## Proof

Let $Y$ be the model, the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md), let $P$ be its set of ports, $p$ the port that is replaced by the base and $p_1$ the port with the star neighbourhoods. The set underlying the bouquet also carries the topology of the [sharp amalgam bouquet](../operators/sharp-amalgam-bouquet.md), called the sharp topology here. It is coarser than the topology of the bouquet, and the two differ only at $p_1$: an open set of the bouquet that does not contain $p_1$ is open in the sharp topology.

The space $X$ is a closed subspace of the bouquet. Functional separation of points passes to subspaces, and normality and paracompactness pass to closed subspaces. If $X$ is functionally Hausdorff, then so is the [sharp topology](sharp-amalgam-bouquet-functional-separation.md), and therefore every finer topology.

*Semiregularity.* We show that every open neighbourhood $W$ of a point $z$ contains the interior of the closure of a smaller open neighbourhood; then the regular open sets form a base. For $z=p_1$ there is even a closed neighbourhood contained in $W$. To see this, let $D$ be a closed neighbourhood of $p_1$ in $Y$ with $D\cap P=\{p_1\}$, and choose for each $x\in X$ a closed neighbourhood $K_x\subseteq D$ of $p_1$ in $Y$ whose image in the copy with index $x$ lies in $W$. The union of these images is a neighbourhood of $p_1$. It is closed, because its trace on each copy is closed and it misses the inverse image of $Y\setminus D$, which is a neighbourhood of all points of $X$ and of $P\setminus\{p,p_1\}$.

Let $z\ne p_1$. Write $\pi$ for the projection of the bouquet onto $Y$, and choose an open $E\ni p_1$ in $Y$ with $\pi(z)\notin\overline E$. The set of points of $W$ with image outside $\overline E$ does not contain $p_1$, so it is open in the sharp topology. The [sharp topology is semiregular](sharp-amalgam-bouquet-functional-separation.md). So there is a set $V\ni z$ contained in $W\setminus\pi^{-1}(\overline E)$ that is the interior of its closure in the sharp topology. Let $G$ be the interior of the closure of $V$ in the topology of the bouquet. The closure of $V$ in the finer topology is contained in the one in the sharp topology, and it misses $\pi^{-1}(E)$. So $p_1\notin G$. Thus $G$ is open in the sharp topology and contained in the closure of $V$ there, which gives $G\subseteq V\subseteq W$. $\blacksquare$
