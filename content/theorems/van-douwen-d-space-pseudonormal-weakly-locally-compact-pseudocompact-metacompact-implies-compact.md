---
name: Compactness of metacompact pseudocompact pseudonormal D-spaces with compact neighbourhoods
kind: implication
hypotheses: [van-douwen-d-space, pseudonormal, weakly-locally-compact, pseudocompact, metacompact]
conclusion: compact
status: lean
lean: TopologyByExample.ClosedPointRetraction.compact_of_dSpace_pseudonormal
---
## Statement

Every [metacompact](../properties/metacompact.md)
[pseudocompact](../properties/pseudocompact.md)
[pseudonormal](../properties/pseudonormal.md)
[weakly locally compact](../properties/weakly-locally-compact.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
is [compact](../properties/compact.md).

## Proof

The [closed-point retraction](van-douwen-d-space-pseudonormal-weakly-locally-compact-connected-locally-connected-implies-sigma-connected.md)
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
