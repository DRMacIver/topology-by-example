---
name: 'Sequentiality from the compact subspace test in a product'
kind: transfer
operator: product
clauses:
  - [~arg1.sequential, ~arg1.r1, ~arg2.sequential, ~result.k1-space, result.sequential]
  - [~arg1.sequential, ~arg1.k1-hausdorff, ~arg2.sequential, ~result.k1-space, result.sequential]
exchange: true
status: lean
lean: TopologyByExample.Alpha.CompactProducts.sequential_coherent
lean_proof: >-
  ⟨fun _ _ _ _ ↦ TopologyByExample.Alpha.CompactProducts.sequential_coherent (.inl inferInstance),
  fun _ _ _ _ ↦ TopologyByExample.Alpha.CompactProducts.sequential_coherent (.inr inferInstance)⟩
---
## Statement

If a [product](../operators/product.md) of two
[sequential](../properties/sequential.md) spaces is a
[$k_1$-space](../properties/k1-space.md), then it is sequential
provided one factor is [$R_1$](../properties/r1.md) or
[$k_1$-Hausdorff](../properties/k1-hausdorff.md).

## Proof

Call the indicated factor $X$ and the other $Y$. Let $K$ be compact
in the product. Its projection $P$ to $X$ lies in a closed compact
regular subspace $S$ of $X$.

Indeed, if $X$ is $R_1$, take $S=\overline P$. For any
$z\in S$, some point of $P$ is topologically indistinguishable
from $z$. Otherwise every point of $P$ could be separated from $z$
by disjoint open sets, and a finite subcover would contradict
$z\in\overline P$. Thus every open cover of $S$ has a finite
subcover by compactness of $P$. Also $S$ is
[regular](weakly-locally-compact-r1-implies-completely-regular.md).
If $X$ is $k_1$-Hausdorff take $S=P$, which is compact Hausdorff and
[closed in $X$](k1-hausdorff-implies-kc-space.md).

The closed subspace $S$ of $X$ is sequential, so $S\times Y$ is
[sequential](product-sequential-regular-countably-compact.md).
A sequentially closed set in $X\times Y$ therefore has closed trace
on $S\times Y$, hence on $K$. The $k_1$ hypothesis gives closedness
in the whole product. $\blacksquare$
