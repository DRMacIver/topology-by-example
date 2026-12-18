---
name: Products of sequential spaces with a locally compact Hausdorff factor
kind: transfer
operator: product
clauses:
  - [~arg1.sequential, ~arg1.locally-compact, ~arg1.t2, ~arg2.sequential, result.sequential]
  - [~arg1.sequential, ~arg2.sequential, ~arg2.locally-compact, ~arg2.t2, result.sequential]
status: lean
lean: TopologyByExample.sequential_prod_locallyCompact_left
lean_proof: "⟨fun _ _ _ _ ↦ TopologyByExample.sequential_prod_locallyCompact_left, fun _ _ _ _ ↦ TopologyByExample.sequential_prod_locallyCompact_right⟩"
---
## Statement

The [product](../operators/product.md) of two [sequential](../properties/sequential.md)
spaces is sequential if either factor is [locally compact](../properties/locally-compact.md)
and [Hausdorff](../properties/t2.md).

## Proof

Let $X$ and $Y$ be sequential, with $X$ locally compact Hausdorff. Suppose
$A \subseteq X \times Y$ is sequentially closed and $(x,y) \notin A$. The
set $\{z : (z,y) \in A\}$ is sequentially closed in $X$, hence closed.
Choose a compact neighbourhood $K$ of $x$ disjoint from it. As a closed
subspace of a sequential space, $K$ is sequential. Thus it is
[sequentially compact](sequential-countably-compact-implies-sequentially-compact.md).

Let $B$ be the projection of $A \cap (K \times Y)$ onto $Y$. If a sequence
$y_n$ in $B$ converges to $w$, choose $x_n \in K$ with $(x_n,y_n) \in A$.
A subsequence of $x_n$ converges to some $z \in K$, so $(z,w) \in A$ and
$w \in B$. Thus $B$ is sequentially closed and hence closed in $Y$. Now
$K \times (Y \setminus B)$ is a neighbourhood of $(x,y)$ disjoint from $A$.
This proves that $A$ is closed. $\blacksquare$
