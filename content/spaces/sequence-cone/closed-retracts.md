---
value: true
status: lean
lean: TopologyByExample.SequenceCone.closedRetracts
---
Let $r:X\to X$ be a retraction onto $A$, so $A$ is exactly the set
of fixed points of $r$. Suppose $A\cap K$ contains a point $a$.
The cone $K$ is [path connected](../../theorems/uniform-cone-path-connected.md).
For any $x\in K$, the image under $r$ of a path from $a$ to $x$
is a path from $a$ to $r(x)$. Hence $r(x)$ cannot equal $p$, which
[forms a path component by itself](results/path-component.md).
The restriction of $r$ to $K$ is therefore a continuous self-map
of the [Hausdorff cone](unique-sequential-limits.md), and its fixed
point set $A\cap K$ is closed in $K$. This also holds if $A\cap K$
is empty.

If $p\notin A$, only finitely many $s_n$ can lie in $A$. Otherwise
a subsequence of fixed points converges to $p$ and by continuity
also to $r(p)\ne p$, contradicting
[uniqueness of sequential limits](unique-sequential-limits.md).
Thus $X\setminus A$ satisfies both conditions for openness.
$\blacksquare$
