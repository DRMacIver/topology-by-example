---
name: Core-compactness and discrete kernels in $T_D$ $d$-spaces with finitely many orbits
kind: implication
hypotheses: [t-d, d-space, finitely-many-orbits, meta-lindelof, core-compact]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.LocallyClosedOrbits.vanDouwen_of_meta_core
---
## Statement

Every [core-compact](../properties/core-compact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) [$T_D$](../properties/t-d.md)
[$d$-space](../properties/d-space.md) with
[finitely many orbits](../properties/finitely-many-orbits.md)
is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

Core-compactness gives a cover by open sets way below the whole
space. Take a point-countable open refinement. Each member remains
way below the whole space since it lies inside an original member.
Every point has a [closed specialisation](locally-closed-orbit-closed-point.md),
so the [point-countable cover criterion](point-countable-way-below-kernel.md)
applies. $\blacksquare$
