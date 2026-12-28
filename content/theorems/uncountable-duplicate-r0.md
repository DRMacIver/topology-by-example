---
name: Symmetry of specialisation in duplicates with uncountable fibres
kind: transfer
operator: uncountable-duplicate
rule: iff-all
property: r0
status: lean
lean: TopologyByExample.UncountableDuplicate.r0_iff
---
## Statement

The [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
of $X$ is [$R_0$](../properties/r0.md) if and only if $X$ is.

## Proof

The specialisation relation on a subspace is the restriction of that
on the ambient space, so symmetry in the duplicate gives symmetry on
its copy of $X$.

Conversely the duplicate is a subspace of $X\times K$ with $K$ Hausdorff.
Points of this product are related by specialisation precisely when their
first coordinates are so related and their second coordinates agree.
Thus symmetry in $X$ gives symmetry in the product and hence in the
duplicate. $\blacksquare$
