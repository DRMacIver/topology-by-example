---
name: A continuous section through every point
status: lean
lean: TopologyByExample.SquareFlaps.exists_section
order: 2
---
## Statement

For every $x \in X$ there is a continuous map $s:I \to X$ satisfying
$p(s(u)) = u$ for all $u \in I$ and $s(p(x)) = x$.

## Proof

For $x = (t,y,0)$ on the square, take $s(u) = (u,y,0)$.

Otherwise $x = (t,y,ty)$ with $t > 0$ and $0 < y \le h(t)$. Put
$$
f(u) = \min\{y,h(u),u/t\}, \qquad s(u) = (u,f(u),u f(u)).
$$
The bound $0 \le f(u) \le h(u)$ puts $s(u)$ on $B$. Since $f(t) = y$, the
section passes through $x$. The function $f$ is continuous for $u > 0$.
The last term in the minimum gives $0 \le f(u) \le u/t$, so $f$ is continuous
at zero too. Hence $s$ is continuous on all of $I$. $\blacksquare$
