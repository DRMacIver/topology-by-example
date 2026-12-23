---
name: Tightness and sequences in tilted sheet bouquets
kind: transfer
operator: tilted-sheet-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.countable-tightness, result.countable-tightness]
  - [~result.countable-tightness, arg1.countable-tightness]
  - [~arg1.sequential, result.sequential]
  - [~result.sequential, arg1.sequential]
  - [~arg1.t1, ~result.frechet-urysohn, arg1.discrete]
  - [~arg1.discrete, result.frechet-urysohn]
  - [~result.first-countable, arg1.finite]
  - [~result.sequentially-discrete]
status: lean
lean: TopologyByExample.SheetBouquet.final_convergence
lean_proof: "TopologyByExample.SheetBouquet.final_convergence X"
---
## Statement

Let $X$ be a nonempty space. The [tilted sheet bouquet](../operators/tilted-sheet-bouquet.md) over $X$ is [countably tight](../properties/countable-tightness.md) or [sequential](../properties/sequential.md) if and only if $X$ has the same property. If $X$ is a [$T_1$ space](../properties/t1.md) and the bouquet is a [Fréchet–Urysohn space](../properties/frechet-urysohn.md), then $X$ is [discrete](../properties/discrete.md). Conversely, the bouquet over a discrete space is a Fréchet–Urysohn space. If the bouquet is [first countable](../properties/first-countable.md), then $X$ is [finite](../properties/finite.md). The bouquet is not [sequentially discrete](../properties/sequentially-discrete.md).

## Proof

The space $Y$ of which the bouquet contains copies is the [union of the rationally tilted sheets of the Knaster–Kuratowski fan](../spaces/rationally-tilted-sheets/index.md). It is [metrizable](../spaces/rationally-tilted-sheets/metrizable.md) and connected with more than one point, and the set $P$ has two points. The [proof for the amalgam bouquet](amalgam-bouquet-convergence.md) of all statements except the last uses only that the model is metrizable and connected with more than one point and that all subsets of $P$ are closed. So it applies here. For the last statement, $Y$ contains a sequence of points that converges to a different point, since it is metrizable and has no isolated point, and the bouquet contains a copy of $Y$. $\blacksquare$
