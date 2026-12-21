---
name: Torsion-free homology in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: torsion-free-homology
status: lean
lean: TopologyByExample.PrivateExtension.torsionFreeHomology_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$
has [torsion-free homology](../properties/torsion-free-homology.md)
if and only if $X$ does.

## Proof

The projection is a [homotopy equivalence](private-extension-acyclic.md).
It induces an isomorphism on integral homology in each degree. $\blacksquare$
