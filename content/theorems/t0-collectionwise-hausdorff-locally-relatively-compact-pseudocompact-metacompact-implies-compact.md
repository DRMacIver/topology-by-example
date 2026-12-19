---
name: Compactness of metacompact pseudocompact collectionwise Hausdorff T₀ spaces with closed compact neighbourhoods
kind: implication
hypotheses: [t0, collectionwise-hausdorff, locally-relatively-compact, pseudocompact, metacompact]
conclusion: compact
status: lean
lean: TopologyByExample.ClosedPointRetraction.compact_of_t0_collectionwiseHausdorff
---
## Statement

Every [metacompact](../properties/metacompact.md)
[pseudocompact](../properties/pseudocompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[locally relatively compact](../properties/locally-relatively-compact.md)
[$T_0$](../properties/t0.md) space
is [compact](../properties/compact.md).

## Proof

The [closed-point retraction](t0-collectionwise-hausdorff-locally-relatively-compact-connected-locally-connected-implies-sigma-connected.md)
uses only the existence of closed specialisations and the ability to
shrink neighbourhoods at closed points. It maps $X$ continuously onto
the Hausdorff subspace $Y$ of closed points, with
$r(x)\in\overline{\{x\}}$. Each compact neighbourhood of a point of $Y$
maps to a compact neighbourhood there, since $r$ fixes $Y$. Thus $Y$
is locally compact Hausdorff, hence completely regular. It is also
pseudocompact as a continuous image.

Metacompactness passes to $Y$. Pull an open cover back by $r$, take a
point-finite open refinement and restrict it to $Y$. Consequently
[$Y$ is compact](completely-regular-pseudocompact-metacompact-implies-compact.md).
Finitely many members of any open cover of $X$ cover $Y$. These also
cover $X$, since an open set containing $r(x)$ contains $x$. $\blacksquare$
