---
name: Closed coincidence sets under continuous injections
kind: general
concerns:
  properties: [k2-hausdorff]
status: lean
lean: TopologyByExample.CompactTests.KTwoHausdorff.of_injective
---
## Statement

If $X$ admits a continuous injection into a
[$k_2$-Hausdorff](../properties/k2-hausdorff.md) space $Y$, then
$X$ is $k_2$-Hausdorff.

## Proof

For maps $f,g:K\to X$ on a compact Hausdorff space, composing both
with the injection preserves their coincidence set. For continuous
$f,g$ that set is therefore closed. $\blacksquare$
