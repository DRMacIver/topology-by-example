---
name: Finite generation of homology for pseudocompact aspherical spaces with open path components and finitely generated free abelian fundamental groups
kind: implication
hypotheses: [aspherical, abelian-fundamental-group, finitely-generated-fundamental-group, torsion-free-fundamental-group, pseudocompact, open-path-components]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.AveragedCones.fg_of_open
---
## Statement

Let $X$ be a [pseudocompact](../properties/pseudocompact.md)
[aspherical](../properties/aspherical.md) space with
[open path components](../properties/open-path-components.md).
If its fundamental groups are
[finitely generated](../properties/finitely-generated-fundamental-group.md),
[torsion-free](../properties/torsion-free-fundamental-group.md) and
[abelian](../properties/abelian-fundamental-group.md), then $X$ has
[finitely generated total homology](../properties/finitely-generated-homology.md).

## Proof

If there were infinitely many path components, choose distinct ones
$C_1,C_2,\ldots$. The real function equal to $n$ on $C_n$ and zero
on all other components would be locally constant, hence continuous,
and unbounded. This contradicts pseudocompactness.

The homotopy groups at any point are those of its path component.
The [path connected case](aspherical-abelian-free-fg-homology.md)
therefore applies to each component. There are only finitely many,
so [finite generation passes to the whole space](finite-path-components-generated-homology.md).
$\blacksquare$
