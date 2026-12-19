---
name: 'Under $\mathsf{OCA}$, connected crossings detect local path connectedness'
kind: general
status: lean
axioms: [oca]
lean: TopologyByExample.Crossing.locallyPathConnectedSpace_iff_crossings
concerns:
  properties: [compact, t2, locally-connected, perfectly-normal, second-countable, locally-path-connected]
---
## Statement

Assume the [Open Coloring Axiom](../axioms/oca.md). Let $X$ be a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md),
[locally connected](../properties/locally-connected.md),
[perfectly normal](../properties/perfectly-normal.md) space.
Then $X$ is [locally path connected](../properties/locally-path-connected.md) if and only if, in each connected open
$U\subseteq X$, every two nonempty open subsets of $U$ meet one
common connected [second-countable](../properties/second-countable.md)
subspace of $U$.

## Proof

For necessity take a path joining points of the open sets. The
compact image of the interval is second countable, since complements
of images of complements of finite unions of basic sets in the
interval form a base for the image.

For sufficiency fix two points in a connected open set $W$. Use
the [monotone projection construction](perfect-compact-monotone-projection.md),
starting with $W$ and the complements of the two singleton points.
Add the following operation to every round. For each triple of
listed opens $U,A,B$, where $U$ is connected inside $W$ and $A,B$
are nonempty subsets of $U$, choose a connected second-countable
witness meeting $A,B$ inside $U$. Add the complements of ambient
closures of members of a countable base of the witness. This is
still countable. As in the [countable union argument](perfect-compact-countable-unions.md),
the projection $q$ has singleton fibres at every point of each witness.

In the compact metric image the indices $G$ of singleton fibres
[form a $G_\delta$](oca-trivial-fibres.md). The connected listed
sets project to a base. Each nonempty such image inside $q[W]$ meets
$G$ in a dense connected set. Indeed any two nonempty open pieces
contain smaller basic images, and the chosen witness projects into
$G$ and meets both. Equal pieces give density, and pieces inducing
opposite sides of a separation would contradict connectedness of
the witness.

Hence $G\cap q[W]$ is locally connected. A separation of it would
separate $q[W]$, since basic neighbourhoods tracing opposite sides
cannot overlap by density. This connected $G_\delta$ is completely
metrizable and therefore [locally path connected](completely-metrizable-locally-connected-implies-locally-path-connected.md).
Join the two projected points in it and lift by the inverse over
singleton fibres, continuous by closedness of $q$. The lift stays
in the saturated set $W$. Connected opens form a base in $X$. $\blacksquare$
