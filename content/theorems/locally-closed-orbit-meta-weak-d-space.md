---
name: Compact neighbourhoods and discrete kernels in $T_D$ $d$-spaces with finitely many orbits
kind: implication
hypotheses: [t-d, d-space, finitely-many-orbits, meta-lindelof, weakly-locally-compact]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.LocallyClosedOrbits.vanDouwen_of_meta_weak
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) [$T_D$](../properties/t-d.md)
[$d$-space](../properties/d-space.md) with
[finitely many orbits](../properties/finitely-many-orbits.md)
is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

Refine the cover by interiors of compact neighbourhoods to a
point-countable open cover. Each member lies in a compact set,
so finitely many members of any open cover of the space cover it.
Since every point has a [closed specialisation](locally-closed-orbit-closed-point.md),
the [point-countable cover criterion](point-countable-way-below-kernel.md)
gives the result. $\blacksquare$
