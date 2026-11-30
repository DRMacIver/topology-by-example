---
value: true
status: lean
lean: TopologyByExample.PostOfficeMetric.zeroDimensionalSpace
---
The balls form a base, so it is enough to show that every ball $B(x, r)$ is closed. Every point
other than the origin is [isolated](almost-discrete.md), so every set not containing the origin is
open.

If $0 \in B(x, r)$, the complement of $B(x, r)$ does not contain the origin, so it is open and
$B(x, r)$ is closed. If $0 \notin B(x, r)$, then $x \ne 0$ and $\|x\| = d(x, 0) \ge r$, so every
$y \ne x$ has $d(x, y) = \|x\| + \|y\| \ge r$ and $B(x, r)$ is $\{x\}$ or empty; both are closed,
since a metric space is T₁. $\blacksquare$
