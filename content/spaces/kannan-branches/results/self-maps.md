---
name: The only continuous self-maps are the identity and constants
order: 2
status: lean
lean: TopologyByExample.KannanBranches.rigid
---
## Statement

Every continuous self-map of the [modified space](../index.md) is
constant or the identity.

## Proof

The new topology is finer than the original one. Along a branch the
indices of the trees are distinct nonnegative integers, so they tend
to $+\infty$. The topology is unchanged away from $+\infty$.

Let $f$ be a continuous self-map. The
[argument for the original space](../../kannan-rajagopalan-hart/countable-endomorphisms.md)
at ordinary nodes still applies. In detail, if a node is moved to
another node and an ultrafilter-large set of children maps into the
target tree, almost all those children in the assigned ultrafilter
have the same image as their parent. Otherwise projecting to the first
letter beyond the image would carry the source ultrafilter to the
target ultrafilter. This uses continuity at the source node into the
original topology.

Suppose some node moves to $t$. For any open neighbourhood $W$ of $t$,
the moved nodes mapping into $W$ meet every tree. Indeed, from an even
tree the open set reaches both odd neighbours. In an odd tree it
contains an open patch of constancy, by the child argument above and
the same restriction to one target tree or one end as in the original
space. The patch has infinitely many closure points in each adjacent
even tree. All have the same image as the patch, so some are moved.

Every open set meeting each tree contains a nonroot in each, by the
condition on children. Thus both ends belong to its closure even in
the modified space. Applying this to the moved nodes above and separating
distinct images by disjoint neighbourhoods shows that both ends map
to $t$. Consequently every moved node has this same image.

The open set of points mapping away from $t$ consists of fixed points,
as does its closure. If nonempty, it too meets every tree. From an
odd tree it reaches a fixed closure point different from $t$ in each
adjacent even tree, and from an even tree it reaches both odd neighbours
by openness. Both ends would then be fixed, contradicting their common
image. Thus $f$ is constant. If no node moved in the first place,
the two ends would also be fixed by density of the nodes. $\blacksquare$
