---
name: Intersections with open convex sets are connected
status: lean
lean: TopologyByExample.BernsteinPlane.isPreconnected_inter_open_convex
---
## Statement

For every open convex subset $O$ of $\mathbb R^2$, the set $A\cap O$ is connected.

## Proof

Suppose open plane sets $U,V$ separate $A\cap O$. Density of $A$ makes
$U\cap O$ and $V\cap O$ disjoint. Choose one point of $A$ in each of them.
The segment joining the two points lies in $O$. By compactness of the segment
and openness of $O$, a sufficiently thin affine rectangle around it stays
inside $O$, with its two end edges respectively in $U\cap O$ and $V\cap O$.

Apply the [plane separation argument](../../../theorems/plane-open-separation-continuum.md)
using this rectangle. It gives a nondegenerate compact connected subset of
$O$ disjoint from $U\cup V$. This set is closed in the plane and must
[meet $A$](meets-continua.md), contradicting $A\cap O\subseteq U\cup V$.
$\blacksquare$
