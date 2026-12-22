---
value: true
status: lean
lean: TopologyByExample.IncidenceStar.coherent
---
## Proof

Every compact set missing $c$ is finite, since the two-point
open sets $S_r$ cover the complement of $c$. Each compact set
therefore has only finitely many leaves, because the
[leaves form a closed set](closed-discrete-continuum.md).

If two compact saturated sets both contain $c$, their intersection
contains the entire star $S_c$. The star is compact since any
open set containing $c$ contains $S_c$. The intersection adds at
most finitely many leaves to it and so is compact. If either set
misses $c$, the intersection is finite. $\blacksquare$
