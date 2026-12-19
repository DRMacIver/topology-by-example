---
name: Pseudonormality, countable dimension and torsion via based loops
kind: implication
hypotheses: [semilocally-simply-connected, finite-dimensional, aspherical, pseudonormal, t0, countably-metacompact, countable-dimensional]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.BasedLoops.pseudo_layers
---
## Statement

Let $X$ be [semilocally simply connected](../properties/semilocally-simply-connected.md),
[finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) and
[pseudonormal](../properties/pseudonormal.md).
If $X$ is [$T_0$](../properties/t0.md),
[countably metacompact](../properties/countably-metacompact.md)
and [countable-dimensional](../properties/countable-dimensional.md),
then $X$ has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Countable dimension bounds the size of specialisation chains by
countability. With countably compact point closures this supplies
[closed specialisations](t0-countably-metacompact-countable-dimensional-closed-point.md)
for all points.

A closed singleton is countable, so pseudonormality separates it
from every closed discrete set missing it by disjoint open sets.
Apply the [based loop criterion](aspherical-based-loops-closed-specialisations.md). $\blacksquare$
