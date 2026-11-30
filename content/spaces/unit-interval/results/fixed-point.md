---
name: Every continuous self-map has a fixed point
status: lean
lean: TopologyByExample.UnitInterval.exists_isFixedPt
order: 1
---
## Statement

Every continuous map $f : I \to I$ has a fixed point: there is $x \in I$ with
$f(x) = x$.

## Proof

The function $g(t) = f(t) - t$ is continuous on $I$, with $g(0) = f(0) \ge 0$ and
$g(1) = f(1) - 1 \le 0$. By the intermediate value theorem $g(x) = 0$ for some
$x \in I$, and then $f(x) = x$. $\blacksquare$
