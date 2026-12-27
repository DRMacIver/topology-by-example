---
name: The fundamental group is infinite cyclic
status: lean
lean: TopologyByExample.SpokedCircle.fundamentalGroup
order: 6
---
## Statement

At every $x\in X$ the
[fundamental group](../../../glossary/fundamental-group.md)
$\pi_1(X,x)$ is isomorphic to the additive group $\mathbb Z$.

## Proof

At $o=j([0])$ the [core inclusion](homotopy-groups.md) induces an
isomorphism from the
[fundamental group of the circle](../../circle/results/fundamental-group.md),
which is infinite cyclic. Since $X$ is [path connected](../path-connected.md),
the [change of basepoint](../../../glossary/fundamental-group.md)
along a path from $o$ to $x$ gives the same conclusion at $x$.
$\blacksquare$
