---
value: true
status: lean
lean: instance
---
## Proof

The product $D\times P$ is compact Hausdorff. Its quotient $X$ is Hausdorff:
two points off $v$ can be separated within the open complement of $v$, and
the closed set $D\times\{p\}$ and any point outside it have disjoint open
neighbourhoods by compact Hausdorff normality. Those neighbourhoods are unions
of equivalence classes and descend to $X$. Hence $X$ is compact Hausdorff and
in particular regular.

The split interval is [hereditarily Lindelöf](../double-arrow/hereditarily-lindelof.md).
Fix a [countable base](../pseudo-arc/second-countable.md) for $P$. Given an
open cover of any subspace $A$ of $D\times P$, refine it by traces of rectangles
$U\times V$, with $V$ in this base. For fixed $V$, the union of the
corresponding sets $U$ is a subspace of $D$, so countably many of those $U$
have the same union. Keeping the corresponding rectangles for every $V$ gives
a countable subcover of $A$ after passing back to the original cover.
Thus $D\times P$ is hereditarily Lindelöf. Every subspace of $X$ is the
continuous image of its inverse image under $q$, so it too is Lindelöf.
A [regular hereditarily Lindelöf space is perfectly normal](../../theorems/regular-hereditarily-lindelof-implies-perfectly-normal.md).
$\blacksquare$
