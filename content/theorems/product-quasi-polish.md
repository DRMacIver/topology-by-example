---
name: Binary products of quasi-Polish spaces
kind: transfer
operator: product
rule: iff-all
property: quasi-polish
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.QuasiPolishSpace.prod
status: lean
lean: TopologyByExample.QuasiPolishSpace.prod_iff
---
## Statement

If both factors are [quasi-Polish](../properties/quasi-polish.md), then so is their [product](../operators/product.md). The converse holds when both factors are nonempty.

## Proof

Take products of countable bases and apply the [complete quasi-metrizability theorem](product-completely-quasi-metrizable.md). Conversely each factor embeds in the product and inherits second countability, and the same theorem gives complete quasi-metrizability. $\blacksquare$
