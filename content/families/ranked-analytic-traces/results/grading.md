---
name: 'Grading the Cantor trace'
order: 30
status: lean
lean: TopologyByExample.RankedTrace.Graded.open_iff
---
## Statement

For a map $a:B\to I$ into a linearly ordered set, refine the Cantor
topology by declaring the sets $\{b:a(b)\le i\}$ open for every
$i\in I$. Call this the *graded trace*. Its basic neighbourhoods
at $b$ are
$$
  V\cap\{y:a(y)\le a(b)\},
$$
where $V$ is an ordinary neighbourhood of $b$ open in $B$.

## Proof

Each displayed set is open. A finite intersection of the new
subbasic opens containing $b$ contains the initial segment through
$a(b)$. The displayed sets therefore refine every neighbourhood. $\blacksquare$
