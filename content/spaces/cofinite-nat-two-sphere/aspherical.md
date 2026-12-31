---
value: false
status: lean
lean: TopologyByExample.CofiniteNatTwoSphere.not_asphericalSpace
---
The sphere embeds as a closed subspace, since every open set in the
sphere is the trace of its union with $\mathbb N$. Take a based map
$([0,1]^2,\partial[0,1]^2)\to(S^2,x)$ representing a
[nonzero element of $\pi_2(S^2,x)$](../sphere/aspherical.md).
Suppose it had a based null-homotopy in the whole space.

The inverse images under this homotopy of $S^2$ and the singletons
$\{k\}$ for $k\in\mathbb N$ are pairwise disjoint closed sets covering
$[0,1]^3$. By [Sierpiński's theorem](../../theorems/sierpinski-theorem.md)
the compact connected Hausdorff cube meets only one of them. The initial
face maps into $S^2$, so the entire homotopy lies in $S^2$, a contradiction. $\blacksquare$
