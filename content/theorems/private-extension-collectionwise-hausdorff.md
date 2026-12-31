---
name: Collectionwise Hausdorffness of a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: collectionwise-hausdorff
status: lean
lean: TopologyByExample.PrivateExtension.collectionwiseHausdorff_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$ is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
if and only if $X$ is.

## Proof

A closed discrete subset of the extension cannot contain a leaf.
It would have to contain the parent as well, and no neighbourhood
of the parent could omit that leaf. The set therefore lies in $X$.
A disjoint open expansion in $X$ pulls back to one in the extension
under the projection that sends each leaf to its parent.

Conversely, $X$ is closed in the extension. A closed discrete subset
of $X$ remains closed and discrete there, and a disjoint open
expansion restricts to one in $X$. $\blacksquare$
