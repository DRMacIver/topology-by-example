---
value: true
status: lean
lean: TopologyByExample.DoubleRay.Long.semiregular
---
Each cap is regular open. Its closure misses the opposite open cap,
which meets every neighbourhood of each base point.

Given $x\in L$ and an open neighbourhood $U$ of $x$, choose an open
$V$ with $x\in V$ and $\overline V$ a proper subset of $L$ contained
in $U$. This is possible by regularity after removing a point other
than $x$ from $U$. The interior of the closure of $D(V)$ is contained
in $D(\overline V)$. Indeed, a wing point in that closure has coordinate
in $\overline V$, and a base point in its interior forces its wing
points to belong to the interior as well. Neither cap lies in the
closure since $\overline V$ is proper, so no pole is in the interior.
Taking interiors of closures thus gives regular open neighbourhoods
inside $D(U)$. Intersecting them with a cap gives regular open
neighbourhoods inside $w_i(U)$. $\blacksquare$
