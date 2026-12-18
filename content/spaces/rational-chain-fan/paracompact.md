---
value: true
status: lean
lean: instance
---
Fix an open cover. Each point has a closed neighbourhood covered by
finitely many members. Away from the tip take the union of the one or
two incident blocks. These are compact as finite unions of compact spaces,
and the union is closed since it has finite or full trace on each block
and misses a tail of each ray. Removing the other blocks and the tip
from the space gives an open set witnessing the neighbourhood property.

For the tip, choose one cover member containing it and in each ray a
tail lying in that member. The union of these tails and the tip is
closed by the same trace test. Its interior contains the tip, since
the union of the omitted initial blocks is closed and misses the tip.

Enumerate the chosen closed neighbourhoods as $K_n$. For each $n$ take
a finite selection covering $K_n$ and remove $\bigcup_{j<n}K_j$ from
each selected open set. The resulting open sets cover each point at
the first index for which it belongs to $K_n$. Each point is in the
interior of some $K_n$, which misses all later sets, so the refinement
is locally finite. $\blacksquare$
