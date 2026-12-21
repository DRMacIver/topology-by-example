---
value: true
status: lean
lean: TopologyByExample.CompactAntipodal.aspherical
---
No sequence in $X$ converges to a point of the remainder. Such a
sequence would eventually avoid each compact subset of $X$, so it
would have a subsequence of distinct terms and no subsequence converging
in $X$. The space $X$ is [second countable](../antipodal-sequences/second-countable.md),
hence [first countable](../../theorems/second-countable-implies-first-countable.md).
Thus
the ranges $A,B$ of the even and odd terms of the distinct subsequence
are closed in $X$. Indeed, a point in the closure outside either range
would be the limit of a further subsequence, since finite sets are closed.
Every point of the remainder belongs to at least one of
$(X\setminus A)^*$ and $(X\setminus B)^*$, as $A$ and $B$ are disjoint.
Neither set contains a tail of the subsequence.

Consequently the inverse image of $X$ under a path is open and
sequentially closed, hence either empty or the whole interval. The
remainder contracts to $p$ since every nonempty relatively open set
contains $p$. One can move every point to $p$ immediately after time
zero. The original space is [aspherical](../antipodal-sequences/aspherical.md).
Every based cube lies entirely in one of these subspaces, so in degrees
at least two it contracts there relative to the boundary. $\blacksquare$
