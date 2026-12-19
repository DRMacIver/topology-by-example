---
name: Torsion in preregular aspherical spaces
kind: implication
hypotheses: [locally-path-connected, semilocally-simply-connected, finite-dimensional, aspherical, r1]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_r1
---
## Statement

Let $X$ be [locally path connected](../properties/locally-path-connected.md),
[semilocally simply connected](../properties/semilocally-simply-connected.md),
[finite-dimensional](../properties/finite-dimensional.md) and
[aspherical](../properties/aspherical.md). If $X$ is
[$R_1$](../properties/r1.md),
then $X$ has
[torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Let $K$ be the compact image of a singular simplex. Any point
distinguishable from every point of $K$ has a neighbourhood missing
$K$, by separating it from each point and taking a finite subcover.
Thus each point of $\overline K$ is indistinguishable from some point
of $K$. Every open cover of $\overline K$ has a finite subfamily
covering $K$, and that subfamily covers $\overline K$ too.
Apply the [compact simplex closure criterion](aspherical-compact-simplex-closures-torsion.md). $\blacksquare$
