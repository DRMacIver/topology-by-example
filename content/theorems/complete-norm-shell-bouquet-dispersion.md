---
name: Dispersion and category of complete norm-shell bouquets
kind: transfer
operator: complete-norm-shell-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.has-dispersion-point]
  - [result.second-category]
status: lean
lean: TopologyByExample.ShellBouquet.baire_dispersion
lean_proof: "TopologyByExample.ShellBouquet.baire_dispersion X"
---
## Statement

The [complete norm-shell bouquet](../operators/complete-norm-shell-bouquet.md) over a nonempty [totally disconnected](../properties/totally-disconnected.md) space has a [dispersion point](../properties/has-dispersion-point.md). The bouquet over any nonempty space $X$ is of the [second category](../properties/second-category.md).

## Proof

The model $Y$ of the bouquet is the [norm-shell dispersion extension of the sequence-split complete Erdős space](../spaces/erdos-split-dispersion-baire/index.md). It is [Hausdorff](../spaces/erdos-split-dispersion-baire/t2.md), [regular](../spaces/erdos-split-dispersion-baire/regular.md) and [Lindelöf](../spaces/erdos-split-dispersion-baire/lindelof.md), so it is paracompact. It is [connected](../spaces/erdos-split-dispersion-baire/has-dispersion-point.md) and has more than one point, and every subset of $P$ is closed. Let $a\in P$ be its [dispersion point](../spaces/erdos-split-dispersion-baire/has-dispersion-point.md), and let $\pi$ be the projection of the bouquet onto $Y$.

The bouquet is the union of connected copies of $Y$ that share the point $a$, so it is connected. Let $y\in Y$. The fibre $\pi^{-1}(y)$ is $X$ if $y=p$, and it is a single point if $y\in P\setminus\{p\}$. If $y\notin P$, it has one point in each copy, and each of its points is isolated in it. So all fibres are totally disconnected if $X$ is. Let $X$ be totally disconnected, and let $C$ be a connected subset of the bouquet that does not contain $a$. Then $\pi(C)$ is a connected subset of $Y\setminus\{a\}$, because $a$ is the only point with image $a$. So $\pi(C)$ has at most one point, and $C$ lies in one fibre. Hence $C$ has at most one point, and $a$ is a dispersion point of the bouquet.

The space $Y$ is a [Baire space](../spaces/erdos-split-dispersion-baire/baire.md), hence of the second category. The set $P$ is closed, and it is nowhere dense: a point in its interior would be isolated in $Y$, because all subsets of $P$ are closed, but a connected $T_1$ space with more than one point has no isolated point. So $Y\setminus P$ is not a countable union of nowhere dense sets. The bouquet contains $Y\setminus P$ as an open subspace, so it is of the second category as well. $\blacksquare$
