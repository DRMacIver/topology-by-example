---
name: Open sets are star-shaped about $0$
status: lean
lean: TopologyByExample.OverlappingInterval.scale_mem
order: 1
---
## Statement

If $U \subseteq X$ is open and $x \in U$, then $tx \in U$ for every $t \in [0, 1]$.

## Proof

Call a set $A \subseteq X$ *star-shaped* if $tx \in A$ whenever $x \in A$ and
$0 \le t \le 1$. The whole space is star-shaped, and so are intersections and
unions of star-shaped sets. Every open set is obtained from $X$ and the generating
intervals by finite intersections and arbitrary unions, so it suffices to show
that the generating intervals are star-shaped.

Let $b > 0$, $x \in [-1, b)$ and $t \in [0, 1]$. If $x \ge 0$ then
$tx \le x < b$; if $x < 0$ then $tx \le 0 < b$. In both cases $tx \in [-1, b)$.
Likewise, if $a < 0$ and $x \in (a, 1]$, then $tx \ge x > a$ when $x \le 0$, and
$tx \ge 0 > a$ when $x > 0$, so $tx \in (a, 1]$. $\blacksquare$
