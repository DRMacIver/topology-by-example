---
value: true
status: lean
lean: TopologyByExample.CubeManifold.small_rational
---
The [cubical covering](cw-complex.md) identifies the rational
homology downstairs with the $G$-invariant part upstairs by
[transfer](../../theorems/cubical-graph-quotient-homology.md).
The characters of the full sign group trivial on $G$ are indexed
by $a\in\mathbb F_2^4$. Their supports are
$S_a=\{v:a\cdot c_v=1\}$, since these are precisely the characters
factoring through the label map.

For each $a$, restrict to the graph induced by $S_a$. Repeatedly
delete the largest numbered vertex whose closed neighbourhood
is contained in that of some other vertex, recomputing neighbourhoods
after each deletion. These [deletions](../../theorems/cubical-graph-character-deletion.md)
preserve the sign eigenspace. For $a=0000$ the graph is empty.
For the remaining binary strings in increasing order from $0001$
to $1111$, the final graph has one vertex, respectively
$$
0,\ 0,\ 2,\ 0,\ 2,\ 3,\ 0,\ 1,\ 0,\ 0,\ 1,\ 0,\ 1,\ 1,\ 0.
$$
For example $a=0010$ gives $\{0,6,8,9\}$. Delete $9$, then $8$,
then $6$, leaving $0$.

The cubical space for at most one vertex is a point or an interval.
It has no positive homology, so all these invariant eigenspaces
vanish in positive degrees. The quotient is
[path connected](connected.md). $\blacksquare$
