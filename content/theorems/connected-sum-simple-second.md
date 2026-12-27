---
name: Fundamental groups under connected sum with a simply connected punctured summand
kind: general
concerns: {properties: [simply-connected, path-connected, compact, homogeneous]}
status: lean
lean: TopologyByExample.CWConnectedSum.fst_fundamentalGroup
---
## Statement

Let $X,Y$ be homogeneous compact Hausdorff spaces obtained by
attaching an $n$-cell to closed subspaces $A,B$ respectively,
with $n\ge3$. Suppose $A$ is path connected and $B$ simply
connected. For the [connected sum](cw-connected-sum-decomposition.md)
$C=X\mathbin{\#}Y$ defined by the two characteristic disks,
projection to $X$ induces an isomorphism on fundamental groups
at every base point.

## Proof

Each open cell supplies Euclidean charts everywhere on its
space by homogeneity. In $C$ the two open sets identified with
the punctured summands, as in the
[homology calculation](connected-sum-split-homology.md), give
charts of the same dimension. Radial deformation retracts the
two open sets onto $A,B$ respectively. Their intersection is a
punctured open ball, homotopy equivalent to $S^{n-1}$ and
therefore simply connected.

In $X$ the punctured summand and the open cell give a cover
with the same overlap. In both covers the second open set is
simply connected. By the [attachment theorem](simply-connected-open-attachment.md)
the inclusion of the first induces an isomorphism on fundamental
groups. Projection identifies the two first open sets by a
homeomorphism, giving the result there. Since $C$ is path
connected, change of base point gives it everywhere. $\blacksquare$
