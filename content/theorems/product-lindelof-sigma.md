---
name: Products of Lindelöf Σ-spaces
kind: transfer
operator: product
rule: iff-all
property: lindelof-sigma
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.LindelofSigma.prod
status: lean
lean: TopologyByExample.LindelofSigma.prod_iff
---
## Statement

The [product](../operators/product.md) of two [Lindelöf Σ-spaces](../properties/lindelof-sigma.md) is a Lindelöf Σ-space.
The converse holds if both spaces are nonempty.

## Proof

*From the factors to the product.* Use products $K\times L$ of
the compact sets and rectangles from the respective countable families.
By the tube lemma, each open neighbourhood of $K\times L$ contains a
product of open neighbourhoods of $K$ and $L$. Refine these in the two
factors separately.

*From the product to the factors.* Nonemptiness makes both projections
onto. Apply the [continuous image theorem](lindelof-sigma-continuous-images.md). $\blacksquare$
