---
value: true
status: lean
lean: TopologyByExample.AnchoredPairs.alphaOne
---
At each point choose decreasing sets $B_n$ refining all
neighbourhoods, each containing almost all terms of every sequence
converging to the point. At an original point take a countable
neighbourhood base in the open metrizable subspace $X$. At $p_D$
take a decreasing neighbourhood base at $o$ in $X$ and adjoin to
each member all $p_E$ with $E\subseteq D$. A sequence tending to
$p_D$ eventually lies in the open set $X\cup\{p_E:E\subseteq D\}$.
View this sequence and its limit as a continuous map on $\omega+1$.
Its [projection](aspherical.md) converges to $o$, giving the
required property.

For countably infinite sets $S_n$ converging to the point,
$S_n\setminus B_n$ is finite, by enumerating $S_n$ without
repetitions. The union of the $S_n\cap B_n$ therefore contains
almost all of each $S_n$. Every neighbourhood contains all but
finitely many of these intersections in full and misses only
finitely many points of each remaining one. $\blacksquare$
