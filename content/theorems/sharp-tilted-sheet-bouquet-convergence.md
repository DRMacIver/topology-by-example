---
name: Bases and sequences in sharp tilted sheet bouquets
kind: transfer
operator: sharp-tilted-sheet-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.first-countable, result.first-countable]
  - [~result.first-countable, arg1.first-countable]
  - [~arg1.countable-tightness, result.countable-tightness]
  - [~result.countable-tightness, arg1.countable-tightness]
  - [~result.frechet-urysohn, arg1.frechet-urysohn]
  - [~result.sequential, arg1.sequential]
  - [~arg1.sigma-locally-finite-base, result.sigma-locally-finite-base]
  - [~result.sigma-locally-finite-base, arg1.sigma-locally-finite-base]
  - [~result.sequentially-discrete]
status: lean
lean: TopologyByExample.SheetBouquet.sharp_convergence
lean_proof: "TopologyByExample.SheetBouquet.sharp_convergence X"
---
## Statement

Let $X$ be a nonempty space. The [sharp tilted sheet bouquet](../operators/sharp-tilted-sheet-bouquet.md) over $X$ is [first countable](../properties/first-countable.md) or [countably tight](../properties/countable-tightness.md), or has a [σ-locally finite base](../properties/sigma-locally-finite-base.md), if and only if $X$ has the same property. If the bouquet is a [Fréchet–Urysohn space](../properties/frechet-urysohn.md) or [sequential](../properties/sequential.md), then so is $X$. The bouquet is not [sequentially discrete](../properties/sequentially-discrete.md).

## Proof

The model $Y$ of the bouquet is the [union of the rationally tilted sheets of the Knaster–Kuratowski fan](../spaces/rationally-tilted-sheets/index.md). It is [metrizable](../spaces/rationally-tilted-sheets/metrizable.md) and connected with more than one point, and the set $P$ has two points. First countability passes to subspaces. Conversely, let $X$ be first countable. The points of the open part of a copy have countable neighbourhood bases, and so has the shared point $a$, namely the inverse images under the projection to $Y$ of the members of a countable base at $a$. At $x\in X$ use the sets of all points $c_{x'}(y)$ with $x'\in V_m$ and $y\in U_n$, where $(V_m)$ and $(U_n)$ are countable open bases at $x$ in $X$ and at $p$ in $Y$ with $a\notin U_n$.

The proofs for the sharp countable metric bridge bouquet of the statements on [countable tightness and sequences](sharp-countable-metric-bridge-bouquet-tightness.md) and on [σ-locally finite bases](sharp-countable-metric-bridge-bouquet-functional-separation.md) use only the facts about the model stated above, so they apply here. Finally, $Y$ is a connected metrizable space with more than one point. So it contains a sequence of points that converges to a different point, and the bouquet contains a copy of $Y$. $\blacksquare$
