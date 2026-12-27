---
name: 'A continuous image of the surface'
order: 7
status: lean
lean: TopologyByExample.PrueferFunction.projects
---
## Statement

There is a continuous surjection $P_A\to[0,1]$.

## Proof

Let $t$ denote height, with $t=0$ at every boundary point.
It is continuous since in every chart it is the second coordinate.
Then $\max(0,\min(1,t-1))$ gives the desired map, taking every value
in $[0,1]$ along the segment $\{(0,t):1\le t\le2\}$. $\blacksquare$
