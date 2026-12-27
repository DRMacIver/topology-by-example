---
name: Products and Lindelöf $G_\delta$ modifications
kind: transfer
operator: product
rule: iff-all
property: lindelof-gdelta-modification
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.LindelofGDeltaModification.prod
status: lean
lean: TopologyByExample.LindelofGDeltaModification.prod_iff
---
## Statement

If $X$ and $Y$ have a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md), then so does their
[product](../operators/product.md) $X\times Y$.
When both factors are nonempty the converse holds.

## Proof

The [modified product](gdelta-modification-product.md) is homeomorphic
to $X_\delta\times Y_\delta$. Since $Y_\delta$ is a
[P-space](gdelta-modification-p-space.md), projection onto it
is [closed](p-space-lindelof-projection.md) with Lindelöf fibres.
The [preimage theorem](lindelof-closed-preimage.md) now gives the result.
Conversely, if both factors are nonempty they are
[continuous images](lindelof-gdelta-modification-images.md) of their product. $\blacksquare$
