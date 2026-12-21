---
name: Torsion-free fundamental groups in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.PrivateExtension.torsionFreeFundamentalGroup_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md)
if and only if $X$ does.

## Proof

The projection is a [homotopy equivalence](private-extension-acyclic.md).
It induces an isomorphism of fundamental groups at each point and its image.
Every point of $X$ occurs as such an image. $\blacksquare$
