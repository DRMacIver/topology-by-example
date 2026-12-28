---
value: false
status: lean
lean: TopologyByExample.OrdinalTip.not_openPaths
---
For any continuous map $f$ from a second countable space into $X$,
the fibre of $p$ is clopen. It is closed since $p$ is closed.
To see it is open, take a countable dense set in $f^{-1}(\omega_1)$.
Its image has a countable upper bound $\beta$. The initial segment
$[0,\beta]$ is closed in $X$, so the entire image of
$f^{-1}(\omega_1)$ lies in it. The fibre of $p$ is therefore the
inverse image of the open set $\{p\}\cup(\beta,\omega_1)$.

In particular every path starting at $p$ is constant, by connectedness
of the unit interval. The singleton $\{p\}$ is not open. $\blacksquare$
