---
name: From local to global arc connectedness in coherent compactly generated spaces
kind: implication
hypotheses: [coherent, k2-space, connected, locally-arc-connected]
conclusion: arc-connected
status: lean
lean: TopologyByExample.EmbeddedArcs.arc_of_coherent
---
## Statement

Every [connected](../properties/connected.md)
[locally arc connected](../properties/locally-arc-connected.md)
[coherent](../properties/coherent.md) [$k_2$-space](../properties/k2-space.md)
is [arc connected](../properties/arc-connected.md).

## Proof

The assertion is vacuous for the empty space. Otherwise fix $z\in X$.
Let $S$ be the set of points lying with $z$ in some path connected
compact Hausdorff subspace of $X$. In particular $z\in S$.

The space is [$T_1$](locally-arc-connected-implies-t1.md), so every
[compact Hausdorff subspace is closed](coherent-k2-t1-compact-hausdorff-closed.md).
The union of two such subspaces is Hausdorff. Indeed, its diagonal
is the union of their diagonals, each closed in the square of the
corresponding subspace and hence closed in the square of the union.

Suppose an arc connected open set $U$ meets $S$ at $x$.
To a subspace witnessing $x\in S$ adjoin an arc in $U$ from $x$
to any other point of $U$. The union is compact Hausdorff and still
path connected, so $U\subseteq S$. Every point has an arc connected
open neighbourhood. Hence $S$ and its complement are open.
By connectedness $S=X$.

Each witnessing subspace is
[injectively path connected](hausdorff-path-connected-implies-injectively-path-connected.md)
and therefore [arc connected](injectively-path-connected-t2-implies-arc-connected.md).
Thus every point other than $z$ can be joined to $z$ by an arc. $\blacksquare$
