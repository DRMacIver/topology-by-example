---
name: The closure of a point is a final segment
status: lean
lean: TopologyByExample.LeftRay.closure_singleton
order: 2
---
## Statement

For every $a \in X$, the closure of $\{a\}$ is $\{s : s \ge a\}$.

## Proof

A point $s$ lies in $\overline{\{a\}}$ if and only if every open set containing
$s$ contains $a$. If $s \ge a$, every open set containing $s$ is a lower set and
so contains $a$. If $s < a$, the open set $\{t : t < a\}$ contains $s$ but not
$a$. $\blacksquare$
