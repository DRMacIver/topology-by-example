---
value: true
status: lean
lean: TopologyByExample.CoarseSphere.locallyConnected
---
The complement of $p$ is open in the coarsening and homeomorphic to the plane, so every point
other than $p$ has a neighbourhood base of connected open sets. It remains to show that every
open set $W$ containing $p$ is connected.

The set $S^2\setminus W$ is countable, so $W\setminus\{p\}$ is homeomorphic to the complement
of a countable set $S$ in the plane. This complement is path connected. Indeed, let $a,b\notin S$.
Only countably many lines through $a$ meet $S$, so some line $L$ through $a$ misses $S$.
Uncountably many lines through $b$ cross $L$ and only countably many of them meet $S$. So two
segments avoiding $S$ join $a$ to $b$.

Every neighbourhood of $p$ has countable complement and therefore meets the uncountable set
$W\setminus\{p\}$. So $p$ lies in the closure of this connected set, and $W$ is
connected. $\blacksquare$
