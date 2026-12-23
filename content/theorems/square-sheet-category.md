---
name: Category of square sheets
kind: transfer
operator: square-sheet
clauses:
  - [~arg1.t1, ~arg1.second-category, result.second-category]
  - [~arg1.t1, ~result.second-category, arg1.second-category]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.Sheet.secondCategory_iff
lean_proof: "⟨fun h ↦ by let := h; exact (TopologyByExample.Sheet.secondCategory_iff (X := X) (P := unitInterval × unitInterval)).2, fun h ↦ by let := h; exact (TopologyByExample.Sheet.secondCategory_iff (X := X) (P := unitInterval × unitInterval)).1⟩"
---
## Statement

Let $X$ be a nonempty [T₁](../properties/t1.md) space. The [square sheet](../operators/square-sheet.md) $\Sigma_Q(X)$ is of the [second category](../properties/second-category.md) if and only if $X$ is.

## Proof

If $X$ is of the second category, then [so is its product with the nonempty locally compact Hausdorff space $Q$](product-locally-compact-second-category-right.md). Conversely, [both factors of a product of the second category are of the second category](product-second-category-factors.md). We show that $\Sigma_Q(X)$ is meagre in itself if and only if the product is.

A closed set of the product is closed in $\Sigma_Q(X)$ and has the same interior there, by the third fact in the [description of the space](../operators/square-sheet.md). So a nowhere dense set of the product is nowhere dense in $\Sigma_Q(X)$, and if the product is meagre in itself, so is $\Sigma_Q(X)$.

For the converse it is enough to show that a nowhere dense set $N$ of $\Sigma_Q(X)$ is meagre in the product. Let $O$ be a nonempty open set of the product. The set $O$ is open in $\Sigma_Q(X)$, so it contains a nonempty open set of $\Sigma_Q(X)$ that is disjoint from $N$, and this contains a set $U\setminus E$ with $U\subseteq O$ open and nonempty in the product and $E$ countable. So $N\cap U$ is countable. Points are nowhere dense in the product, since $X$ is T₁ and $Q$ has no isolated point. So $N\cap U$ is meagre. The union of all open sets $U$ for which $N\cap U$ is meagre is therefore dense. By the Banach category theorem the intersection of $N$ with this union is meagre, and the rest of $N$ is nowhere dense. $\blacksquare$
