---
name: 'Compact generation from compact coherence and one compactly generated factor'
kind: transfer
operator: product
clauses:
  - [~arg1.r1, ~arg2.k2-space, ~result.k1-space, result.k2-space]
  - [~arg1.k1-hausdorff, ~arg2.k2-space, ~result.k1-space, result.k2-space]
exchange: true
status: lean
lean: TopologyByExample.Alpha.CompactProducts.generated_of_coherent
lean_proof: >-
  ⟨fun _ _ _ ↦ TopologyByExample.Alpha.CompactProducts.generated_of_coherent (.inl inferInstance),
  fun _ _ _ ↦ TopologyByExample.Alpha.CompactProducts.generated_of_coherent (.inr inferInstance)⟩
---
## Statement

Suppose $X$ is [$R_1$](../properties/r1.md) or
[$k_1$-Hausdorff](../properties/k1-hausdorff.md), and $Y$ is
[compactly generated](../properties/k2-space.md).
If $X\times Y$ is a [$k_1$-space](../properties/k1-space.md) then
it is compactly generated.

## Proof

Let $A$ have closed preimage under each continuous map into $X\times Y$
from a compact Hausdorff space. For each compact $K\subseteq X\times Y$
the first projection of $K$ lies in a compact regular subspace $S$ of
$X$, by the [compact projection argument](product-sequential-k1-test.md).
Since $S$ is compact, it is a $k_1$-space, so
[preregularity gives compact generation](k1-space-r1-implies-k2-space.md).
Also $S$ is locally compact by regularity and compactness.

Thus $S\times Y$ is
[compactly generated](product-locally-compact-k2-space.md).
Every compact Hausdorff test in $S\times Y$ is a test in $X\times Y$
after inclusion. Hence $A$ has closed trace on $S\times Y$ and
therefore on $K$. The $k_1$ assumption now gives closedness of $A$.
$\blacksquare$
