---
name: "Products of weakly σ-discrete spaces"
kind: transfer
operator: product
rule: iff-all
property: weakly-sigma-discrete
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.WeaklySigmaDiscreteSpace.prod
status: lean
lean: TopologyByExample.WeaklySigmaDiscreteSpace.prod_iff
---
## Statement

The [product](../operators/product.md) of two [weakly σ-discrete](../properties/weakly-sigma-discrete.md) spaces
is weakly σ-discrete. If both factors are nonempty, the converse also holds.

## Proof

Given discrete layers $A_i$ and $B_j$ in the two spaces, the
sets $A_i\times B_j$ form a countable cover. They are discrete
since products of isolating neighbourhoods isolate their points.
List the products in order of increasing $i+j$, breaking ties
by increasing $i$. By the [closure criterion](weakly-sigma-discrete-closure-criterion.md),
$\overline{A_i}\subseteq\bigcup_{a\le i} A_a$ and likewise
for the second factor. Thus
$\overline{A_i\times B_j}=\overline{A_i}\times\overline{B_j}$
is contained in the union of this product and the earlier products.
Apply the closure criterion again.

Conversely, fixing a point in either factor gives a continuous
injection of the other factor into the product. Pull back the
layers along this injection. Their inverse images are discrete.
Continuity also preserves closed initial unions under inverse image. $\blacksquare$
