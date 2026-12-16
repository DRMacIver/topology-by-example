---
value: true
status: lean
lean: TopologyByExample.FanBridgeTree.sigmaLocallyFiniteBase
---
Choose a countable base of $Z\setminus\{q\}$ and a sequence of positive
radii tending to zero, all less than $d(p,q)$. To form one family, fix a
radius $r$ and a basic open set $B$ of $Z\setminus\{q\}$. In each block
take the same one of the following shapes.

* Use $B$ in one specified row, omitting the foot if this is the limit row.
* Use $B$ in the limit row and in every row beyond a specified index.

Keep only points at distance greater than $r$ from $q$. Also take a
singleton for each vertex outside the blocks. Expand each of these sets
by repeatedly adjoining the open $r$-balls about $q$ in all rows attached
to points already in the set, with the attachment point itself understood
as already present. Take the union over all finite stages. This preserves
openness in the blocks, since the added balls miss the feet. The result
is open by construction.

These countably many families form a base. Inside a prescribed open
neighbourhood take a smaller one satisfying the uniform attachment
condition. Choose a radius smaller than its thickness and, for a point
in a row, smaller than the distance of that point from $q$. At the
limit foot use the second shape, with $B$ small enough to fit in the
neighbourhood in the limit row and in the indicated tail. At other
points a single row or a singleton suffices. The expansion remains in
the prescribed neighbourhood.

For fixed parameters the expanded sets are pairwise disjoint. Each
point added in an expansion has a unique predecessor and belongs to no
initial set of the family. Tracing back to the initial set therefore
determines the member uniquely. The same reasoning shows that expanding
an arbitrary set by $r$ cannot make it meet any additional member.

At a point of a row take the whole row together with the parts of all
other rows in its block at distance greater than $r$ from $q$. This is
open within the block since $r<d(p,q)$. It meets at most the expansion
from this block and the one containing the attachment point of the
chosen row. Its expansion is thus an open neighbourhood meeting at most
two members. At a vertex outside the blocks the expansion of its
singleton suffices. Each family is locally finite. $\blacksquare$
