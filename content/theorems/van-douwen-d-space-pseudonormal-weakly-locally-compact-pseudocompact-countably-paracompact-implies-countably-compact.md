---
name: Countable compactness of countably paracompact pseudocompact pseudonormal D-spaces with compact neighbourhoods
kind: implication
hypotheses: [van-douwen-d-space, pseudonormal, weakly-locally-compact, pseudocompact, countably-paracompact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.ClosedPointRetraction.countablyCompact_of_dSpace_pseudonormal
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[pseudocompact](../properties/pseudocompact.md)
[pseudonormal](../properties/pseudonormal.md)
[weakly locally compact](../properties/weakly-locally-compact.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
is [countably compact](../properties/countably-compact.md).

## Proof

The [closed-point retraction](van-douwen-d-space-pseudonormal-weakly-locally-compact-connected-locally-connected-implies-sigma-connected.md)
uses only the existence of closed specialisations and the ability to
shrink neighbourhoods at closed points. It maps $X$ continuously onto
the Hausdorff subspace $Y$ of closed points, with
$r(x)\in\overline{\{x\}}$. Each compact neighbourhood of a point of $Y$
maps to a compact neighbourhood there, since $r$ fixes $Y$. Thus $Y$
is locally compact Hausdorff, hence completely regular. It is also
pseudocompact as a continuous image.

Take a locally finite open refinement of a countable open cover of
$X$. Its restrictions to $Y$ are locally finite, so
[only finitely many are nonempty](pseudocompact-locally-finite-open.md).
The corresponding refinement members cover $Y$, hence also $X$ since
every open set containing $r(x)$ contains $x$. Passing back to the
original cover gives a finite subcover. $\blacksquare$
