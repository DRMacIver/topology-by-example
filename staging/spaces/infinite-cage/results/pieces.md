---
name: The pieces $D_n$ are pairwise disjoint, compact and path connected
status: lean
lean: TopologyByExample.InfiniteCage.pieces_spec
order: 1
---
## Statement

The sets $D_n$, $n \ge 1$, are pairwise disjoint, and each of them is compact and path connected.

## Proof

*Each $D_n$ is compact and path connected.* The sets $A_n$ and $B_n$ are segments, and $C_n$ is the
image of $[0, 1/n]$ under a continuous map; so all three are compact and path connected. The arc
$C_n$ meets $A_n$ at $(1/n, 2n, 0)$ (note $2n \le 3n$) and $B_n$ at $(0, 2n, 0)$, so their union
$D_n$ is path connected, and it is compact as a union of three compact sets.

*The $D_n$ are pairwise disjoint.* Let $m \ne n$. Points of $A_m$ have first coordinate $1/m$, points of $A_n$ have $1/n$, and points
of $B_n$ have $0$, so $A_m$ meets neither $A_n$ nor $B_n$. A point of $A_m$ has third coordinate $0$,
while a point of $C_n$ with first coordinate $1/m$ has third coordinate
$\frac1m(\frac1n - \frac1m) \ne 0$; so $A_m$ does not meet $C_n$. Points of $B_m$ have second
coordinate within $\frac12$ of $2m$, and points of $B_n$ and $C_n$ within $\frac12$ of $2n$; since
$|2m - 2n| \ge 2$, $B_m$ meets neither. Points of $C_m$ have second coordinate $2m$ and points of
$C_n$ have $2n$. Exchanging the roles of $m$ and $n$ gives the remaining cases. $\blacksquare$
