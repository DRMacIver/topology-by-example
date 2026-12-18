---
value: true
status: lean
lean: TopologyByExample.ThomasPlank.subparacompact
---
Given an open cover $(U_i)_{i\in I}$, partition each row into open pieces
subordinate to the cover. Take the trace of one member containing the right
endpoint, then assign each remaining isolated point to a single member
containing it. For each $i$, let $R_i$ be the union of the pieces assigned
to $i$ over all rows. These sets are open and pairwise disjoint because
the rows are. Likewise obtain open, pairwise disjoint $C_i$ on the columns,
starting with their top endpoints.

At stage $n$, delete the closed row $L_n=S\times\{n\}$ from the column pieces
and take the open refinement
$$\mathcal V_n=\{R_i\cup(C_i\setminus L_n):i\in I\}.$$
The row pieces still cover all rows, and the column pieces still cover the
top edge. Each point of $L_n$ belongs to exactly one member at stage $n$,
and each point of the top edge belongs to exactly one member at every stage.
$\blacksquare$
