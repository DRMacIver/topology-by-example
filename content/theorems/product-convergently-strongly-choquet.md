---
name: Binary products of convergently strongly Choquet spaces
kind: transfer
operator: product
rule: iff-all
property: convergently-strongly-choquet
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.prod
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.prod_iff
---
## Statement

If both factors are [convergently strongly Choquet](../properties/convergently-strongly-choquet.md), then so is their [product](../operators/product.md). The converse holds when both factors are nonempty.

## Proof

Refine each marked open set to a rectangle about the mark. Feed its factors to the two strategies and reply with the product of their answers. The pair of limits belongs to every move. Nestedness lets one take the later of the two stages witnessing refinement of a basic rectangle. For reflection apply the [open image theorem](convergent-choquet-open-images.md) to the projections. $\blacksquare$
