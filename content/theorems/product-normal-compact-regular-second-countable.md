---
name: Normality of products with a compact regular second-countable factor
kind: transfer
operator: product
clauses:
  - [~arg1.normal, ~arg1.countably-paracompact, ~arg2.compact, ~arg2.regular, ~arg2.second-countable, result.normal]
  - [~arg1.compact, ~arg1.regular, ~arg1.second-countable, ~arg2.normal, ~arg2.countably-paracompact, result.normal]
status: lean
lean: TopologyByExample.normalSpace_prod_of_countablyParacompactSpace
lean_proof: "⟨fun _ _ _ _ _ ↦ TopologyByExample.normalSpace_prod_of_countablyParacompactSpace, fun _ _ _ _ _ ↦ TopologyByExample.normalSpace_prod_of_compact_regular_secondCountable_left⟩"
---
## Statement

If $X$ is [normal](../properties/normal.md) and [countably paracompact](../properties/countably-paracompact.md), and $Y$ is compact, [regular](../properties/regular.md) and [second countable](../properties/second-countable.md), then $X \times Y$ and $Y \times X$ are normal.

## Proof

For $X \times Y$, let $A$ and $B$ be disjoint closed sets. Because $Y$ is compact, regular and second countable, it has a countable base, and each fibre $\{x\} \times Y$ admits a finite union of basic open sets in $Y$ separating its intersections with $A$ and $B$ with closure disjoint from $B$. Indexing these finite unions by $\mathbb{N}$ produces a countable open cover of $X$ on which a fixed open set in $Y$ separates $A$ from $B$. Applying countable paracompactness of $X$ to shrink and assemble the resulting open strips produces disjoint open neighbourhoods of $A$ and $B$ in $X \times Y$. Coordinate interchange is a homeomorphism and gives the result for $Y \times X$. $\blacksquare$
