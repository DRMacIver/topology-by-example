---
name: Finite generation of fundamental groups in private extensions
kind: transfer
operator: private-extension
rule: iff-all
property: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.PrivateExtension.finitelyGeneratedFundamentalGroup_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$ has
[finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md)
at every point if and only if $X$ does.

## Proof

The projection is a [homotopy equivalence](private-extension-acyclic.md).
It identifies the fundamental group at any point of the extension with
the fundamental group at its image. Every point of $X$ occurs as such
an image. $\blacksquare$
