---
name: The exponent of the homeomorphism group divides four
order: 1
status: lean
lean: TopologyByExample.FiniteSubsetOrder.LeafPairs.fourth_power
---
## Statement

Every homeomorphism $h$ of the [space with paired leaves](../index.md)
satisfies $h^4=\mathrm{id}$.

## Proof

The order is recovered from the least open neighbourhoods, so $h$ is
an order automorphism. It preserves the maximal points, the leaves.
The selectors are exactly the points having infinitely many strict
successors, all of them leaves. Indeed points of level $3$ have just
two strict successors, and each point at a lower level lies below
a point of level $3$. Hence $h$ preserves $P$.

The [translation argument for the finite-subset order](../../finite-subset-order/results/translations.md)
uses only the well-order of the index set. Thus $h$ acts on $P$ by a
translation and $h^2$ fixes $P$ pointwise. The greatest member of $P$
below either leaf of $p$ is $p$. Consequently $h^2$ permutes the two
leaves of each $p$ and $h^4$ fixes all leaves. Each selector is
determined by the leaves above it, so $h^4$ fixes all selectors too. $\blacksquare$
