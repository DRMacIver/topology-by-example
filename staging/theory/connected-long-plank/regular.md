---
name: Regularity of the connected long-plank corkscrew
kind: general
status: lean
lean: TopologyByExample.ConnectedLongPlank.regularSpace
---
## Statement

The connected long-plank corkscrew is regular.

## Proof

The closed long ray and the real unit interval are compact Hausdorff spaces.
Their product is regular, and so is its subspace $P$ obtained by deleting
the upper-right corner. The two gluing edges are closed and disjoint in $P$.
The double Jones construction with a regular level space and two disjoint
closed gluing sets is regular. Its $T_1$ property follows from that of $P$;
in particular, the corkscrew is Hausdorff.
$\blacksquare$
