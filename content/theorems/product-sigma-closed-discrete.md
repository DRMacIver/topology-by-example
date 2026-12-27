---
name: "Products of σ-closed-discrete spaces"
kind: transfer
operator: product
rule: iff-all
property: sigma-closed-discrete
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.SigmaClosedDiscreteSpace.prod
status: lean
lean: TopologyByExample.SigmaClosedDiscreteSpace.prod_iff
---
## Statement

The [product](../operators/product.md) of two [σ-closed-discrete](../properties/sigma-closed-discrete.md) spaces
is σ-closed-discrete. If both factors are nonempty, the converse also holds.

## Proof

Given discrete layers $A_i$ and $B_j$ in the two spaces, the
sets $A_i\times B_j$ form a countable cover. They are discrete
since products of isolating neighbourhoods isolate their points.
The products are closed since both of their factors are closed.

Conversely, fixing a point in either factor gives a continuous
injection of the other factor into the product. Pull back the
layers along this injection. Their inverse images are discrete.
Continuity also preserves closed layers under inverse image. $\blacksquare$
