---
value: true
status: lean
lean: instance
---
## Proof

Write $r(\varnothing) = 0$ for the root, and for a nonempty list $x$ let $r(x)$ be one more than the third coordinate of its most recent letter. For every list $x$, $u_x$-almost every letter has third coordinate larger than any given $n$, so $u_x$-almost all children of $x$ have $r > n + 1$. Hence, for every set $S$ and every $n$, the set $S \cup \{x : r(x) > n\}$ is open, and $S$ is the intersection of these sets over $n$; so every set is a $G_\delta$. Countable sets are closed, as for [anticompactness](anticompact.md), so points are closed; with a base of clopen sets ([zero-dimensional](zero-dimensional.md)) this makes the space Hausdorff. It is [paracompact](hereditarily-paracompact.md), so it is normal, since [paracompact Hausdorff spaces are normal](../../theorems/paracompact-t2-implies-normal.md). A normal space in which every closed set is a $G_\delta$ is perfectly normal. $\blacksquare$
