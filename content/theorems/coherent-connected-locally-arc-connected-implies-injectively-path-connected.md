---
name: Injective paths in connected coherent locally arc connected spaces
kind: implication
hypotheses: [coherent, connected, locally-arc-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.EmbeddedArcs.injective_of_coherent
---
## Statement

Every [connected](../properties/connected.md)
[coherent](../properties/coherent.md) space that is
[locally arc connected](../properties/locally-arc-connected.md) is
[injectively path connected](../properties/injectively-path-connected.md).

## Proof

Fix $z\in X$. Let $S$ consist of $z$ and all points joined to $z$
by an injective path. Suppose an arc connected open set $U$ contains
a point $y\in S$. For any other $x\in U$, take an arc in $U$ from
$x$ to $y$. Since $X$ is
[$T_1$](locally-arc-connected-implies-t1.md), the
[arc and path joining lemma](embedded-arc-injective-path-coherent.md)
gives $x\in S$. Thus $U\subseteq S$.

Every point has an arc connected open neighbourhood. Each such
neighbourhood lies either in $S$ or in its complement, so $S$ is
clopen. It contains $z$, hence connectedness gives $S=X$.
$\blacksquare$
