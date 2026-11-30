---
value: true
status: lean
lean: TopologyByExample.InfiniteBroom.preconnectedSpace
---
Let $P = \bigcup_n L_n$ be the union of the bristles. Each point of $P$ is joined to $o$ by a path
along its bristle, by the theorem that
[two points of a convex set are joined by a path inside it](../../theorems/convex-set-path-connected.md)
applied to the segment $L_n$; so any two points of $P$ are joined by a path through $o$, and $P$
is path connected, hence connected, since
[path connected spaces are connected](../../theorems/path-connected-implies-connected.md).

Every point $(x, 0)$ of $(1/2, 1] \times \{0\}$ lies in the closure of $P$, as the limit of the
points $(x, x/(n + 1)) \in L_n$. So $P \subseteq B \subseteq \overline{P}$, and $B$ is not the
union of two disjoint nonempty sets open in $B$, by the theorem that
[a set between a preconnected set and its closure is preconnected](../../theorems/preconnected-between-closure.md).
$\blacksquare$
