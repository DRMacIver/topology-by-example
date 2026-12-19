---
name: Discrete kernels from meta-Lindelöfness, finitely many orbits and compact neighbourhoods
kind: implication
hypotheses: [finitely-many-orbits, torsion-homeomorphism-group, t0, meta-lindelof, weakly-locally-compact]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_meta_weak_orbits
---
## Statement

A [meta-Lindelöf](../properties/meta-lindelof.md) [$T_0$](../properties/t0.md) space
with [finitely many orbits](../properties/finitely-many-orbits.md) and a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen
if it has [compact neighbourhoods](../properties/weakly-locally-compact.md).

## Proof

Order points by $x\le y$ if $x\in\overline{\{y\}}$. Each orbit
is an [antichain](t0-torsion-finitely-many-orbits-implies-d-space.md),
so a strictly descending chain has at most as many terms as there
are orbits. Below each point there is therefore a minimal point,
which is closed.

Cover $X$ by the interiors of compact neighbourhoods. Each is way
below $X$ since a finite part of any open cover of $X$ covers the
corresponding compact neighbourhood.
Take a point-countable open refinement by meta-Lindelöfness.
Its members are still way below $X$, since this condition passes
to smaller open sets. The
[point-countable cover criterion](point-countable-way-below-kernel.md)
now gives the result. $\blacksquare$
