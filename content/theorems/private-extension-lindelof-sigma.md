---
name: Lindelöf Σ-spaces and private extensions
kind: transfer
operator: private-extension
rule: iff-all
property: lindelof-sigma
status: lean
lean: TopologyByExample.PrivateExtension.lindelofSigma_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$
is a [Lindelöf Σ-space](../properties/lindelof-sigma.md)
if and only if $X$ is.

## Proof

The projection onto $X$ is a
[proper surjection](private-extension-lindelof-products.md).
The property passes to [proper inverse images](lindelof-sigma-proper-preimages.md)
and to [continuous images](lindelof-sigma-continuous-images.md). $\blacksquare$
