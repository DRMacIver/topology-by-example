---
name: Dispersion and category of norm-shell bouquets
kind: transfer
operator: norm-shell-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.has-dispersion-point]
  - [~result.second-category]
status: lean
lean: TopologyByExample.ShellBouquet.meagre_dispersion
lean_proof: "⟨(TopologyByExample.ShellBouquet.meagre_dispersion X).1, not_not_intro (TopologyByExample.ShellBouquet.meagre_dispersion X).2⟩"
---
## Statement

The [norm-shell bouquet](../operators/norm-shell-bouquet.md) over a nonempty [totally disconnected](../properties/totally-disconnected.md) space has a [dispersion point](../properties/has-dispersion-point.md). The bouquet over any nonempty space $X$ is [meagre](../properties/second-category.md).

## Proof

The model $Y$ of the bouquet is the [norm-shell dispersion extension of the sequence-split Erdős space](../spaces/erdos-split-dispersion-meagre/index.md). It is [Hausdorff](../spaces/erdos-split-dispersion-meagre/t2.md), [regular](../spaces/erdos-split-dispersion-meagre/regular.md) and [Lindelöf](../spaces/erdos-split-dispersion-meagre/lindelof.md), so it is paracompact. It is [connected](../spaces/erdos-split-dispersion-meagre/has-dispersion-point.md) and has more than one point, and every subset of $P$ is closed. Let $a\in P$ be its [dispersion point](../spaces/erdos-split-dispersion-meagre/has-dispersion-point.md), and let $\pi$ be the projection of the bouquet onto $Y$.

The bouquet is the union of connected copies of $Y$ that share the point $a$, so it is connected. Let $y\in Y$. The fibre $\pi^{-1}(y)$ is $X$ if $y=p$, and it is a single point if $y\in P\setminus\{p\}$. If $y\notin P$, it has one point in each copy, and each of its points is isolated in it. So all fibres are totally disconnected if $X$ is. Let $X$ be totally disconnected, and let $C$ be a connected subset of the bouquet that does not contain $a$. Then $\pi(C)$ is a connected subset of $Y\setminus\{a\}$, because $a$ is the only point with image $a$. So $\pi(C)$ has at most one point, and $C$ lies in one fibre. Hence $C$ has at most one point, and $a$ is a dispersion point of the bouquet.

The map $\pi$ is open: the image of an open set $W$ is the union of the sets $c_x^{-1}(W)$, where $c_x$ maps $Y$ onto the copy with index $x$. Inverse images of nowhere dense sets under a continuous open map are nowhere dense. Since $Y$ is [meagre](../spaces/erdos-split-dispersion-meagre/second-category.md), so is the bouquet. $\blacksquare$
