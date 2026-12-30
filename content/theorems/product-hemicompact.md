---
name: A product of two nonempty spaces is hemicompact iff both factors are
kind: transfer
operator: product
rule: iff-all
property: hemicompact
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.ProductSelections.hemi
status: lean
lean: TopologyByExample.ProductSelections.hemi_iff
---
## Statement

For nonempty spaces $X$ and $Y$, the [product](../operators/product.md)
$X\times Y$ is [hemicompact](../properties/hemicompact.md) if and
only if both factors are hemicompact.

## Proof

Given countable cofinal families $(K_i)$ and $(L_j)$ of compact
sets in the factors, take all the rectangles $K_i\times L_j$.
These are compact, and they form a cofinal family because both
projections of a compact set are compact.

Conversely, the factors are retracts of the product. The images
under a retraction of a cofinal family of compact sets are again
cofinal, since a compact set in the retract is compact in the
ambient space. $\blacksquare$
