---
value: true
status: lean
lean: TopologyByExample.Pseudocircle.preconnectedSpace
---
Let $C$ be a set that is both open and closed. If $a_i \in C$, then $b_0, b_1 \in C$, since every
open set containing $a_i$ contains them. If $b_j \in C$, then $a_0, a_1 \in C$, since every open
set containing $a_i$ contains $b_j$, so $a_i$ lies in the closure of $C$, which is $C$. So if $C$
contains any point, it contains a point $a_i$ or a point $b_j$, then all four points. Hence the
only sets that are both open and closed are $\emptyset$ and the whole space. $\blacksquare$

Being also [Alexandrov](alexandrov.md), the space is path connected, since
[connected locally path connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md).
