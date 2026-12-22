---
value: true
status: lean
lean: TopologyByExample.LuzinLevels.normal
lean_proof: TopologyByExample.LuzinLevels.normal required_pos_diamond
---
Take disjoint closed sets $H,K$. For each set take the union of its
[open regions of condensation](results/regions.md) over all heights.
The two unions are disjoint. Otherwise two of the regions would meet,
and [simultaneous closure](results/simultaneous.md) would give a
point of $H\cap K$ at the larger of their heights.

The inverse images of these unions contain all but countably many
points of $H,K$ respectively. Choose a
[clopen initial segment](results/segments.md) containing every
exception. On this segment separate the two traces by disjoint open
neighbourhoods as above. On its complement use the two disjoint
inverse images. $\blacksquare$
