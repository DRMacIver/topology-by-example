---
value: true
status: lean
lean: TopologyByExample.LocalMore.compact_complement
---
## Proof

Every Euclidean closed set $F$ is compact in this topology. Indeed, choose
one member of an open cover that meets $F$, unless $F$ is empty. Its complement
is Euclidean compact, so the remaining part of $F$ is Euclidean compact and
has a finite subcover.

Given a basic neighbourhood $\mathbb{R}\setminus K$ of $x$, enlarge the
Euclidean compact set $K$ to a Euclidean compact set $L$ whose interior
contains $K$ and which still misses $x$. Then
$\mathbb{R}\setminus\operatorname{int} L$ is a compact neighbourhood of
$x$ contained in $\mathbb{R}\setminus K$. $\blacksquare$
