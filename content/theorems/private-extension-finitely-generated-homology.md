---
name: Finite generation of homology in private extensions
kind: transfer
operator: private-extension
rule: iff-all
property: finitely-generated-homology
status: lean
lean: TopologyByExample.PrivateExtension.finitelyGeneratedHomology_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$ has
[finitely generated total homology](../properties/finitely-generated-homology.md)
if and only if $X$ does.

## Proof

The projection is a [homotopy equivalence](private-extension-acyclic.md),
so the integral homology groups agree up to isomorphism in each degree.
This preserves both finite generation and eventual vanishing. $\blacksquare$
