---
name: "The $k_1$-Hausdorff property in countable powers"
kind: transfer
operator: countable-power
rule: iff-all
property: k1-hausdorff
status: lean
lean: TopologyByExample.CompactTests.KOneHausdorff.power_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) if and only if $X$ is.

## Proof

Apply [preservation by products](arbitrary-product-k1-hausdorff.md).
For the converse use the [continuous injection](continuous-injection-k1-hausdorff.md)
sending $x$ to the constant sequence with value $x$. $\blacksquare$
