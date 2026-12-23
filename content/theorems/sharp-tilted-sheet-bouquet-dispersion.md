---
name: Dispersion, category and chains of sharp tilted sheet bouquets
kind: transfer
operator: sharp-tilted-sheet-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.has-dispersion-point]
  - [~result.second-category]
  - [~result.pseudocompact]
  - [~result.strongly-connected]
  - [~result.countable-chain-condition, arg1.countable]
  - [~result.lindelof, arg1.countable]
  - [~arg1.countable, result.separable]
  - [~arg1.countable, result.lindelof]
status: lean
lean: TopologyByExample.SheetBouquet.sharp_dispersion
lean_proof: "⟨(TopologyByExample.SheetBouquet.sharp_dispersion X).1, not_not_intro (TopologyByExample.SheetBouquet.sharp_dispersion X).2.1, (TopologyByExample.SheetBouquet.sharp_dispersion X).2.2⟩"
---
## Statement

The [sharp tilted sheet bouquet](../operators/sharp-tilted-sheet-bouquet.md) over a nonempty [totally disconnected](../properties/totally-disconnected.md) space has a [dispersion point](../properties/has-dispersion-point.md). The bouquet over any nonempty space $X$ is [meagre](../properties/second-category.md), and it is neither [pseudocompact](../properties/pseudocompact.md) nor [strongly connected](../properties/strongly-connected.md). If it is a [Lindelöf space](../properties/lindelof.md) or satisfies the [countable chain condition](../properties/countable-chain-condition.md), then $X$ is [countable](../properties/countable.md). If $X$ is countable, then the bouquet is [separable](../properties/separable.md) and Lindelöf.

## Proof

The model $Y$ of the bouquet is the [union of the rationally tilted sheets of the Knaster–Kuratowski fan](../spaces/rationally-tilted-sheets/index.md). It is [metrizable](../spaces/rationally-tilted-sheets/metrizable.md) and connected with more than one point, and the set $P$ has two points. Let $a\in P$ be its [dispersion point](../spaces/rationally-tilted-sheets/has-dispersion-point.md), and let $\pi$ be the projection of the bouquet onto $Y$. It is continuous. The space $Y$ is [meagre](../spaces/rationally-tilted-sheets/second-category.md), so it is not compact, because a nonempty compact metrizable space is of the second category. The arguments for the norm-shell bouquet on [dispersion and category](norm-shell-bouquet-dispersion.md) and on [functions and chains](norm-shell-bouquet-chains.md) use only these facts, and they prove everything except the last sentence. If $X$ is countable, the bouquet is the union of countably many copies of $Y$. This space is [second countable](../spaces/rationally-tilted-sheets/second-countable.md), so it is separable and Lindelöf, and so is the union. $\blacksquare$
