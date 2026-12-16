---
value: true
status: lean
lean: instance
---
## Proof

Let $(F_j)_{j\in J}$ be a [discrete family](../../properties/collectionwise-normal.md)
of closed subsets. Each vertex will receive at most one label $j\in J$, with
every vertex of $F_j$ receiving $j$. At each apex give just the required
label, if any.

Suppose the label at $w$ has been decided. In the copy at $(w,i)$ take the
closed sets $r_{w,i}^{-1}(F_j)$. If $w$ has label $k$ and $r_{w,i}(p)$
belongs to no $F_j$ for $j\ne k$, add $p$ to the set for $k$. This still
gives a discrete closed family. The original family is discrete by continuity,
and the enlarged sets are pairwise disjoint with every subunion closed,
since the change adds at most one point to a closed union.

Expand these sets to pairwise disjoint open subsets of $Z$. Such an expansion
exists since [metrizable spaces are monotonically normal](../../theorems/metrizable-implies-monotonically-normal.md)
and hence [hereditarily collectionwise normal](../../theorems/monotonically-normal-implies-hereditarily-collectionwise-normal.md).
Delete $q$ from every expansion except the one with the label of $a_i$, if any.
The sets remain open and still contain the prescribed closed sets.
Give the children the corresponding labels on these open sets and leave all
other children unlabelled. Continue at each finite stage.

The resulting label classes pull back to open sets on all copies, including
at $q$ by the choice of the apex labels. If $w$ has label $k$, the closed set
$\bigcup_{j\ne k} F_j$ misses $w$, so for a large set of $i$ the foot
$r_{w,i}(p)$ avoids this union and receives label $k$. Thus the classes are
open in the tree and give the required disjoint expansion. $\blacksquare$

The tree is therefore [normal](../../theorems/collectionwise-normal-implies-normal.md).
