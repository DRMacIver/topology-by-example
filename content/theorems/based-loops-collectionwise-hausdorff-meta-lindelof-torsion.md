---
name: Collectionwise Hausdorffness, meta-Lindelöf refinements and torsion via based loops
kind: implication
hypotheses: [semilocally-simply-connected, finite-dimensional, aspherical, collectionwise-hausdorff, t0, countably-metacompact, meta-lindelof]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.BasedLoops.cwh_meta
---
## Statement

Let $X$ be [semilocally simply connected](../properties/semilocally-simply-connected.md),
[finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) and
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
If $X$ is [$T_0$](../properties/t0.md),
[countably metacompact](../properties/countably-metacompact.md)
and [meta-Lindelöf](../properties/meta-lindelof.md),
then $X$ has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Countable metacompactness and meta-Lindelöfness give
[compact singleton closures](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md).
Each contains a closed point by $T_0$.

Adjoin a closed point to a closed discrete set missing it. The
union is closed discrete. Expand its points to pairwise disjoint
open sets and take the union of the opens belonging to the original
set to separate it from the added point.
Apply the [based loop criterion](aspherical-based-loops-closed-specialisations.md). $\blacksquare$
