---
name: Dispersion, category and chains of tilted sheet bouquets
kind: transfer
operator: tilted-sheet-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.has-dispersion-point]
  - [~result.second-category]
  - [~result.pseudocompact]
  - [~result.strongly-connected]
  - [~result.countable-chain-condition, arg1.countable]
  - [~result.lindelof, arg1.countable]
status: lean
lean: TopologyByExample.SheetBouquet.final_dispersion
lean_proof: "⟨(TopologyByExample.SheetBouquet.final_dispersion X).1, not_not_intro (TopologyByExample.SheetBouquet.final_dispersion X).2.1, (TopologyByExample.SheetBouquet.final_dispersion X).2.2⟩"
---
## Statement

The [tilted sheet bouquet](../operators/tilted-sheet-bouquet.md) over a nonempty [totally disconnected](../properties/totally-disconnected.md) space has a [dispersion point](../properties/has-dispersion-point.md). The bouquet over any nonempty space $X$ is [meagre](../properties/second-category.md), and it is neither [pseudocompact](../properties/pseudocompact.md) nor [strongly connected](../properties/strongly-connected.md). If it is a [Lindelöf space](../properties/lindelof.md) or satisfies the [countable chain condition](../properties/countable-chain-condition.md), then $X$ is [countable](../properties/countable.md).

## Proof

The space $Y$ of which the bouquet contains copies is the [union of the rationally tilted sheets of the Knaster–Kuratowski fan](../spaces/rationally-tilted-sheets/index.md). It is [metrizable](../spaces/rationally-tilted-sheets/metrizable.md) and connected with more than one point, and the set $P$ has two points. Let $a\in P$ be its [dispersion point](../spaces/rationally-tilted-sheets/has-dispersion-point.md), and let $\pi$ be the projection of the bouquet onto $Y$. It is continuous. The space $Y$ is [meagre](../spaces/rationally-tilted-sheets/second-category.md), so it is not compact, because a nonempty compact metrizable space is of the second category.

The set underlying the bouquet also carries the coarser topology of the [sharp tilted sheet bouquet](../operators/sharp-tilted-sheet-bouquet.md). The proof of the [corresponding statement](sharp-tilted-sheet-bouquet-dispersion.md) for this topology shows that the complement of $a$ is totally disconnected in it if $X$ is totally disconnected. So this complement is also totally disconnected in the finer topology. The bouquet is connected, since it is a union of connected copies of $Y$ that share $a$. So $a$ is a dispersion point.

The image under $\pi$ of an open set $W$ is the union of the open sets $c_x^{-1}(W)$, where $c_x$ maps $Y$ onto the copy with index $x$. So $\pi$ is open, and the inverse images of nowhere dense sets are nowhere dense. Hence the bouquet is meagre. The other properties pass to coarser topologies. So the bouquet is neither pseudocompact nor strongly connected, because the sharp one is not, and $X$ is countable if the bouquet is a Lindelöf space or satisfies the countable chain condition. $\blacksquare$
