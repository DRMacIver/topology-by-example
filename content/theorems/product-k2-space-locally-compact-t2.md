---
name: Products of compactly generated spaces with locally compact Hausdorff spaces
kind: transfer
operator: product
clauses:
  - [~arg1.k2-space, ~arg2.locally-compact, ~arg2.t2, result.k2-space]
  - [~arg1.locally-compact, ~arg1.t2, ~arg2.k2-space, result.k2-space]
status: lean
lean: TopologyByExample.compactlyGenerated_prod_lch_right
lean_proof: "⟨fun _ _ _ ↦ TopologyByExample.compactlyGenerated_prod_lch_right, fun _ _ _ ↦ TopologyByExample.compactlyGenerated_prod_lch_left⟩"
---
## Statement

The ordinary [product](../operators/product.md) of a
[compactly generated](../properties/k2-space.md) space and a
[locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) space is compactly generated.

## Proof

Let $X$ be compactly generated and $Y$ locally compact Hausdorff.
Suppose a map $f:X\times Y\to Z$ is continuous after precomposition
with every continuous map from a compact Hausdorff space.
Then $f$ is also continuous after precomposition with any continuous
map from a compactly generated space, by applying the same test there.

In particular each slice $f(x,-)$ is continuous. Write $F(x)=f(x,-)$
and give $C(Y,Z)$ the compact-open topology. For every continuous
$p:K\to X$ from a compact Hausdorff space, the map
$(k,y)\mapsto f(p(k),y)$ is continuous because $K\times Y$ is itself
locally compact Hausdorff. Currying gives continuity of $F\circ p$.
Compact generation of $X$ now gives continuity of $F$.
Evaluation is continuous since $Y$ is locally compact Hausdorff,
so $f$ is continuous as required. Interchange the factors for
the other assertion. $\blacksquare$
