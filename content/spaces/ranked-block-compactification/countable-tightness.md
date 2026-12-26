---
value: true
status: lean
lean: TopologyByExample.RelabelledBlocks.countablyTight
lean_proof: "TopologyByExample.RelabelledBlocks.countablyTight TopologyByExample.RankedBlocks.labels"
---
In $X$, if a set meets a block infinitely then a sequence of distinct
points of the intersection converges to the label. By the closed-set
criterion in the [KC proof](kc-space.md), $X$ is sequential and hence
[countably tight](../../theorems/sequential-implies-countable-tightness.md).

Say a block *supports* a set $S\subseteq X$ if it meets $S$ infinitely.
A compact subset $K$ of $X$ has only finitely many supporting blocks.
Indeed, it [contains their labels](kc-space.md) and is
[countable](strategically-rothberger.md), so there are at most countably
many. If there were infinitely many, enumerate them without repetitions
as $A_0,A_1,\ldots$. Pick $x_n\in K\cap A_n$ outside all earlier
blocks, possible by almost disjointness. The points are distinct, so
some block meets their set infinitely. It supports $K$, yet each
$A_n$ meets the chosen set only among $x_0,\ldots,x_n$.

Conversely, if only finitely many blocks support $S$, they cover all but
finitely many points of $S$. Otherwise a block meets the remainder
infinitely and is itself supporting. The supporting blocks with their
labels, together with the finitely many remaining points, form a
compact set in $X$ containing $S$.

Consequently $\infty\in\overline S$ exactly when infinitely many blocks
support $S$. In this case take the union of the intersections of $S$
with countably infinitely many such blocks. This countable subset of
$S$ still has infinitely many supporting blocks. $\blacksquare$
