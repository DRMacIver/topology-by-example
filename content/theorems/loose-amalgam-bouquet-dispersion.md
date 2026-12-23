---
name: Dispersion sets and category of loose amalgam bouquets
kind: transfer
operator: loose-amalgam-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.biconnected]
  - [~arg1.totally-disconnected, result.has-countable-dispersion-set]
  - [~result.has-dispersion-point]
  - [result.baire]
  - [~result.lindelof]
  - [~result.separable]
  - [~result.countable-chain-condition]
  - [~result.pseudocompact]
  - [~result.strongly-connected]
  - [~result.sequentially-discrete]
status: lean
lean: TopologyByExample.LiphamAmalgam.loose_dispersion
lean_proof: "let h := TopologyByExample.LiphamAmalgam.loose_dispersion X; ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.1, h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2, TopologyByExample.LiphamAmalgam.both_not_sequentiallyDiscreteSpace X true⟩"
---
## Statement

For nonempty $X$ the [loose amalgam bouquet](../operators/loose-amalgam-bouquet.md) over $X$ is a [Baire space](../properties/baire.md) without a [dispersion point](../properties/has-dispersion-point.md). It is not [Lindelöf](../properties/lindelof.md), not [separable](../properties/separable.md), not [pseudocompact](../properties/pseudocompact.md) and not [strongly connected](../properties/strongly-connected.md), and it does not satisfy the [countable chain condition](../properties/countable-chain-condition.md). If $X$ is [totally disconnected](../properties/totally-disconnected.md), then the bouquet is [biconnected](../properties/biconnected.md) and has a [countable dispersion set](../properties/has-countable-dispersion-set.md). The bouquet is not [sequentially discrete](../properties/sequentially-discrete.md).

## Proof

Let $Y$ be the model, the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md), let $K$ be its core and $P=K\cup\{p\}$ its set of ports, where $p$ is the port that is replaced by the base. Write $\pi$ for the projection of the bouquet onto $Y$. It is continuous and onto. Each copy of $Y$ in the bouquet is mapped homeomorphically onto $Y$.

The space $Y$ is [completely metrizable](../spaces/cantor-tree-metric-amalgam/completely-metrizable.md) and [not separable](../spaces/cantor-tree-metric-amalgam/separable.md), so it is not Lindelöf. A metrizable space that is pseudocompact or satisfies the countable chain condition is Lindelöf, and the distance from a point is a nonconstant real function on $Y$. So $Y$ is not Lindelöf, separable, pseudocompact or strongly connected, and it does not satisfy the countable chain condition. These properties pass to continuous images, so the bouquet does not have them either.

The open parts of the copies are disjoint open sets, each homeomorphic to the open subspace $Y\setminus P$ of $Y$. They are Baire spaces, and so is their union. It is dense, since $Y$ is connected with more than one point and $P$ is closed and discrete. So the [bouquet is a Baire space](baire-dense-open-subspace.md).

The copies are connected and share the points of $K$, so the bouquet is connected. If one point is removed from a copy, [what remains of the copy is connected](../spaces/cantor-tree-metric-amalgam/has-dispersion-point.md) and has more than one point. So the bouquet has no dispersion point.

Let $X$ be totally disconnected. The fibre of $\pi$ at $p$ is $X$, the fibres at the points of $K$ are single points, and the other fibres are discrete. So a connected set in the bouquet with more than one point has an image with more than one point. Two connected sets with more than one point in $Y$ [meet in $K$](../spaces/cantor-tree-metric-amalgam/biconnected.md). So two connected sets with more than one point in the bouquet also meet in $K$. Hence the bouquet is biconnected. A connected set that misses $K$ has at most one point, so the countable set $K$ is a dispersion set.

Finally, $Y$ is metrizable without isolated points, so it has a convergent sequence of distinct points, and the copies of $Y$ in the bouquet have one as well. $\blacksquare$
