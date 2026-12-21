---
name: Vanishing first homology in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: trivial-first-homology
status: lean
lean: TopologyByExample.PrivateExtension.trivialFirstHomology_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$
has [trivial first homology](../properties/trivial-first-homology.md)
if and only if $X$ does.

## Proof

The projection is a [homotopy equivalence](private-extension-acyclic.md).
It induces an isomorphism on first integral homology. $\blacksquare$
