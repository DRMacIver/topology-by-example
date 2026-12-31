---
name: 'Discontinuous composition of homeomorphisms'
order: 42
status: lean
lean: TopologyByExample.ThinDeletion.not_compactOpenHomeoGroup_of_slh_compl
---
## Statement

Let $X$ be a nonempty [Hausdorff](../../../properties/t2.md) space without isolated
points. Suppose that $X$ is
[strongly locally homogeneous](../../../properties/strongly-locally-homogeneous.md)
and that $X\setminus F$ is [connected](../../../properties/connected.md) for every
finite $F\subseteq X$. Then for every $\kappa$ the space $X_\kappa$ does not have a
[compact-open topological homeomorphism group](../../../properties/compact-open-homeo-group.md).

## Proof

*Motions fixing a finite set.* Let $F\subseteq X$ be finite. The homeomorphisms of $X$
fixing each point of $F$ act transitively on $X\setminus F$. Indeed, the orbits of this
action on the open set $X\setminus F$ are open by strong local homogeneity, and
$X\setminus F$ is connected.

*Composition is discontinuous at the identity.* Compact subsets of $X_\kappa$ are
[finite](../values/anticompact.md). Hence each neighbourhood of the identity in the
compact-open topology on $\mathrm{Homeo}(X_\kappa)$ contains all $h$ with $h(p)\in V_p$
for $p\in P$, where $P$ is a finite set and each $V_p$ is an open neighbourhood of $p$
in $X_\kappa$.

Choose disjoint nonempty open sets $U,E\subseteq X$ and a point $x\in U$. Suppose that
composition is continuous at the pair of identity maps. Then there are $P$ and
$(V_p)_{p\in P}$ as above such that $g(f(x))\in U$ whenever $f$ and $g$ both lie in the
corresponding neighbourhood. We may assume $x\in P$. The set $V_x$ contains a
nonempty open subset of $X$, since allowed deletions are nowhere dense. As $X$ is
Hausdorff without isolated points, $V_x$ and $E$ are infinite. Choose $y\in V_x\setminus P$ and $w\in E\setminus P$.
By the first part there are homeomorphisms $f,g$ of $X$ such that $f$ fixes
$P\setminus\{x\}$ and sends $x$ to $y$, while $g$ fixes $P$ and sends $y$ to $w$.
Both [act on $X_\kappa$](symmetries.md) and lie in the chosen neighbourhood, but
$g(f(x))=w\notin U$. $\blacksquare$
