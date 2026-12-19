---
name: Closed coincidence sets on uniform-height cones
kind: transfer
operator: uniform-cone
rule: iff-all
property: k2-hausdorff
status: lean
lean: TopologyByExample.UniformCone.kTwoHausdorff_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is
[$k_2$-Hausdorff](../properties/k2-hausdorff.md) exactly when $X$ is.

## Proof

The [injection](k2-hausdorff-injection.md) of $X$ at height one gives
one direction. Conversely, suppose $X$ is $k_2$-Hausdorff. The positive
part $X\times(0,1]$ is [$k_2$-Hausdorff](product-k2-hausdorff.md)
since coincidence in the product means coincidence in both coordinates.
The height function is continuous into $[0,1]$ and its zero fibre is
a singleton. Thus the positive part contains every nonsingleton fibre.
The [open subspace criterion](k2-hausdorff-open-chart.md) applies.
$\blacksquare$
