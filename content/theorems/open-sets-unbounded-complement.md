---
name: 'Unbounded complementary components and high homology'
kind: general
concerns: {properties: [topological-manifold, embeddable-in-euclidean-space]}
status: lean
lean: TopologyByExample.singularHomology_open_of_unbounded_components
---
## Statement

Suppose $U$ is open in a $d$-dimensional real normed space $E$,
$d\ge2$, and every component of $E\setminus U$ is unbounded.
Then $H_m(U;F)=0$ for every field $F$ and $m\ge d-1$.

## Proof

Fix a cycle with compact support $C\subseteq U$. For each
$p\notin U$, the component of $p$ in $E\setminus C$ contains its
component in $E\setminus U$, so is unbounded. Since $E\setminus C$
is open, its components are path connected. Take a path $\gamma$
from $p$ to a point $q$ outside a ball $B$ containing $C$, avoiding $C$.

In $E\setminus\{p\}$ the map $x\mapsto x-\gamma(t)+p$ on $C$
deforms the inclusion to a map factoring through $B$, since
$x\mapsto x-q+p$ misses $p$ on $B$. Thus the inclusion kills the
cycle in positive degree. Apply [detection by punctures](puncture-detection-open-sets.md). $\blacksquare$
