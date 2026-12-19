---
name: A nonscattered compactum maps onto the Hilbert cube
kind: general
concerns: {properties: [compact, scattered, t2]}
status: lean
lean: TopologyByExample.exists_surjective_hilbertCube_of_not_scattered
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
space $X$ which is not [scattered](../properties/scattered.md) admits
a continuous surjection onto $[0,1]^{\mathbb N}$.

## Proof

Fix a nonempty subset $S$ without isolated points. Begin with the
single open set $X$. Given a finite family of open sets meeting $S$,
choose a point of $S$ in each. Then choose a second point in each,
avoiding the entire first list. This is possible because every
nonempty relatively open subset of $S$ is infinite.

By normality, take disjoint closed neighbourhoods $A_n,B_n$ of the
two finite sets of points at step $n$. Replace each open set by
its intersections with the interiors of $A_n$ and $B_n$. All the
resulting open sets still meet $S$. Thus every choice of one set from
each of finitely many pairs has nonempty intersection.

The closed set $\bigcap_n(A_n\cup B_n)$ maps continuously onto
$\{0,1\}^{\mathbb N}$ by recording which side of each pair contains
a point. The coordinates are continuous by closedness and disjointness,
and every sequence is realised by compactness. Partition the coordinates
into countably many infinite lists and interpret each list as binary
digits after the binary point. The resulting map onto $[0,1]^{\mathbb N}$
is continuous by uniform convergence in each coordinate. Extend each
coordinate to $X$ by the Tietze extension theorem, keeping values in
$[0,1]$. The extension is still onto. $\blacksquare$
