---
value: true
status: lean
lean: TopologyByExample.MADRationalCylinder.nowhere
---
For each $y\in Y$ the map $q\mapsto(y,q)$ is continuous. Indeed, for any
sequence converging in $\mathbb Q$, its image together with the image of
its limit is compact in the ordinary product. The cylinder induces the
ordinary product topology on that compact set, so the image sequence still
converges. First countability of $\mathbb Q$ gives continuity.

Thus a compact neighbourhood of $(y,q)$ would project to a compact
neighbourhood of $q$ in $\mathbb Q$, since the second projection is
continuous. But [compact subsets of the rationals have empty interior](../rationals/results/compact-sets-have-empty-interior.md).
$\blacksquare$
