---
value: false
status: lean
lean: TopologyByExample.LargeBlockTrees.power_not_meta
---
On one star of the [tree](index.md) fix a letter $d$ and mark
the child $c(x,d)$ of each point $x$ in the
[block](../../theorems/uncountable-hyperconnected-block.md).
Every subset of the marked points is closed in the star. Indeed its
complement omits at most one letter at each point, so is large
everywhere. Take the open cover of the star by complements of all
but one marked point, varying the point retained. Pull it back to
the tree by the [coordinate of this star](../../theorems/large-block-trees.md).

Any open refinement must cover the $2^{\mathfrak c}$ marked points
by distinct members. Yet every member meeting the star also meets
the following subset of size at most $\mathfrak c$. Fix countably
infinitely many points of the block and take their children with
letters in the [common support](../../theorems/separation-common-support.md).
Every nonempty open trace on the star is large at all but finitely
many of the chosen points, so contains such a child. A point-countable
refinement would therefore have at most $\mathfrak c$ members meeting
the star. $\blacksquare$
