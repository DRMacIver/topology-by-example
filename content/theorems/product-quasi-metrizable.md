---
name: Binary products of quasi-metrizable spaces
kind: transfer
operator: product
rule: iff-all
property: quasi-metrizable
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.QuasiMetrizableSpace.prod
status: lean
lean: TopologyByExample.QuasiMetrizableSpace.prod_iff
---
## Statement

If both factors are [quasi-metrizable](../properties/quasi-metrizable.md), then so is their [product](../operators/product.md). The converse holds when both factors are nonempty.

## Proof

Use the maximum of the two quasi-metrics. Its forward balls are products of forward balls of the same radius. Conversely, fixing one coordinate embeds the other factor as a subspace, to which the quasi-metric restricts. $\blacksquare$
