---
name: Separation axioms in tilted sheet bouquets
kind: transfer
operator: tilted-sheet-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.t1, result.t1]
  - [~arg1.t2, result.t2]
  - [~arg1.urysohn, result.urysohn]
  - [~result.urysohn, arg1.urysohn]
  - [~arg1.functionally-hausdorff, result.functionally-hausdorff]
  - [~result.functionally-hausdorff, arg1.functionally-hausdorff]
  - [~arg1.regular, result.regular]
  - [~result.regular, arg1.regular]
  - [~arg1.completely-regular, result.completely-regular]
  - [~result.completely-regular, arg1.completely-regular]
  - [~result.normal, arg1.normal]
  - [~result.paracompact, arg1.paracompact]
  - [result.semiregular]
status: lean
lean: TopologyByExample.SheetBouquet.final_separation
lean_proof: "TopologyByExample.SheetBouquet.final_separation X"
---
## Statement

Let $X$ be a nonempty space. The [tilted sheet bouquet](../operators/tilted-sheet-bouquet.md) over $X$ is a [$T_1$ space](../properties/t1.md) or [Hausdorff](../properties/t2.md) if $X$ is. It is a [Urysohn space](../properties/urysohn.md), [functionally Hausdorff](../properties/functionally-hausdorff.md), [regular](../properties/regular.md) or [completely regular](../properties/completely-regular.md) if and only if $X$ has the same property. If the bouquet is [normal](../properties/normal.md) or [paracompact](../properties/paracompact.md), then so is $X$. The bouquet is [semiregular](../properties/semiregular.md) for every $X$.

## Proof

The space $Y$ of which the bouquet contains copies is the [union of the rationally tilted sheets of the Knaster–Kuratowski fan](../spaces/rationally-tilted-sheets/index.md). It is [metrizable](../spaces/rationally-tilted-sheets/metrizable.md) and connected with more than one point, and the set $P$ has two points. If $X$ is a $T_1$ space, then the trace of a single point on $X$ and on each copy has at most one point and is closed, so the bouquet is a $T_1$ space. For the other statements, the [proof for the countable metric bridge bouquet](countable-metric-bridge-bouquet-separation-axioms.md) uses only that the model is metrizable and connected with more than one point and that all subsets of $P$ are closed. So it applies here. $\blacksquare$
