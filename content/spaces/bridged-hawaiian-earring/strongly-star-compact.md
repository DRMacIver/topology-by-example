---
value: false
status: lean
lean: TopologyByExample.LineBridges.BridgedEarring.not_strongly_star
---
## Proof

Cover the space by the old earring and one open chart per
bridge. Each chart consists of the bridge and the two open
half-lines in the [definition](index.md), taken with no bound
on the parameter.

Given a finite set $F$, take $N$ above the indices of its
bridges and of the circles represented in $F\setminus\{o\}$.
Choose a request $d_k$ on a circle of index greater than $N$.
Then $k>N$. The chart at $b_{2k}$ uses that circle and circle
$k+2$, and misses the common point $o$. Thus it misses $F$.
Since no other member of the cover contains $b_{2k}$, this
bridge lies outside the star of $F$. $\blacksquare$
