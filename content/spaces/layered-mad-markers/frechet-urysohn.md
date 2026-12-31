---
value: false
status: lean
lean: TopologyByExample.MadMarkers.not_frechet
---
Every open neighbourhood of $z_*$ contains some $y_A$, since
$\mathcal A$ is infinite. It therefore contains $d_n$ for all but
finitely many $n\in A$. Hence $z_*$ belongs to the closure of
$D=\{d_n:n\in\mathbb N\}$.

Take a sequence in $D$. If its range is finite, the complement of
the range is an open neighbourhood of $z_*$. Otherwise some
$A\in\mathcal A$ contains infinitely many of the indices occurring
in its range. Delete $y_A$ and every $d_n$ with $n\in A$ from the
space. The remainder is open, since each $B\in\mathcal A$ distinct
from $A$ meets $A$ in only finitely many indices. This neighbourhood
of $z_*$ misses infinitely many terms of the sequence. Thus no
sequence in $D$ converges to $z_*$. $\blacksquare$
