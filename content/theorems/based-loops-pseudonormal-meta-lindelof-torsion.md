---
name: Pseudonormality, meta-Lindelöf refinements and torsion via based loops
kind: implication
hypotheses: [semilocally-simply-connected, finite-dimensional, aspherical, pseudonormal, t0, countably-metacompact, meta-lindelof]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.BasedLoops.pseudo_meta
---
## Statement

Let $X$ be [semilocally simply connected](../properties/semilocally-simply-connected.md),
[finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) and
[pseudonormal](../properties/pseudonormal.md).
If $X$ is [$T_0$](../properties/t0.md),
[countably metacompact](../properties/countably-metacompact.md)
and [meta-Lindelöf](../properties/meta-lindelof.md),
then $X$ has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Countable metacompactness and meta-Lindelöfness give
[compact singleton closures](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md).
Each contains a closed point by $T_0$.

A closed singleton is countable, so pseudonormality separates it
from every closed discrete set missing it by disjoint open sets.
Apply the [based loop criterion](aspherical-based-loops-closed-specialisations.md). $\blacksquare$
