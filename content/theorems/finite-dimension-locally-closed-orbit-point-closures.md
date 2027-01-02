---
name: 'Compact point closures in finite-dimensional $T_D$ monotone convergence spaces with finitely many orbits'
kind: implication
hypotheses: [finite-dimensional, t-d, d-space, finitely-many-orbits]
conclusion: compact-point-closures
status: lean
lean: TopologyByExample.CompactPointClosures.of_locallyClosed_orbits
---
## Statement

A [finite-dimensional](../properties/finite-dimensional.md) [$T_D$](../properties/t-d.md)
[$d$-space](../properties/d-space.md) with [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md)
has [compact point closures](../properties/compact-point-closures.md).

## Proof

For $x\in X$, choose a [minimal element](locally-closed-orbit-minima.md)
$y$ of $\overline{\{x\}}$ in the [specialisation order](../glossary/specialisation-preorder.md).
Every point of $\overline{\{y\}}$ belongs to $\overline{\{x\}}$ and lies
below $y$, so equals $y$. Thus $y$ is closed. The existence of such a
point for every $x$ [gives compact point closures in finite dimension](finite-dimensional-compact-point-closures.md).
$\blacksquare$
