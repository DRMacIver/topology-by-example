---
name: Countably metacompact spaces with open homeomorphism orbits and countable dispersion are R₀
kind: implication
hypotheses: [open-orbits, has-countable-dispersion-set, countably-metacompact]
conclusion: r0
status: lean
lean: TopologyByExample.OrbitCompactClosures.r0_of_dispersion
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
space with [open homeomorphism orbits](../properties/open-orbits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [R₀](../properties/r0.md).

## Proof

For each $x\in X$ the set $K=\overline{\{x\}}$ is
[countable](open-orbits-dispersion-countable-point-closures.md).
Any cover of $K$ by ambient open sets therefore has a countable
subcover. Add $X\setminus K$ to this subcover and take a point-finite
open refinement. Every open set meeting $K$ contains $x$, so just
finitely many members of the refinement meet $K$. They give a finite
subcover of the original cover. Thus $K$ is compact, and the
[compact point closure criterion](open-orbits-compact-point-closures.md)
applies. $\blacksquare$
