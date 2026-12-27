---
name: The fundamental group of a connected sum along top cells
kind: general
concerns: {properties: [compact, t2, path-connected, simply-connected]}
status: lean
lean: TopologyByExample.CWConnectedSum.fundamentalGroup
---
## Statement

Let $X,Y$ be compact Hausdorff spaces obtained by attaching an
$n$-cell to nonempty path connected closed subspaces $A,B$
respectively, with $n\ge3$. Form $C=X\mathbin{\#}Y$ by the
[cylinder construction](cw-connected-sum-decomposition.md)
using these two characteristic disks. For any $z\in C$, $x\in X$
and $y\in Y$,
$$
\pi_1(C,z)\cong\pi_1(X,x)\ast\pi_1(Y,y).
$$

## Proof

The two open sets in the
[connected sum cover](connected-sum-split-homology.md)
are homeomorphic to the spaces obtained from $X,Y$ by deleting
the centres of their respective cells. They retract by radial
deformation onto $A,B$, so both are path connected. Their
intersection is an open cylinder on $S^{n-1}$, hence simply
connected. In particular $C$ is path connected.

By [Seifert–van Kampen](seifert-van-kampen.md) the group at a
point of the cylinder is the free product of the two groups of
the open sets. [Restoring each top cell](attaching-higher-cell-fundamental-group.md)
identifies these groups with those of $X$ and $Y$. Each space
remains path connected upon attaching its cell, so change of
basepoint gives the formula at the stated points. $\blacksquare$
