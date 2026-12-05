---
value: true
status: lean
lean: TopologyByExample.BingHArcSpace.preconnectedSpace
---
## Proof

For every edge $(x, y) \in E(X)$, define $\gamma_{x, y} : I \to A(X)$ by $\gamma_{x, y}(0) = v(x)$,
$\gamma_{x, y}(1) = v(y)$, and $\gamma_{x, y}(t) = e(x, y; t)$ for $t \in (0, 1)$. Conditions (2)
and (3) in the definition of the topology ensure that $\gamma_{x, y}$ is continuous, so any two
vertices are joined by a path in $A(X)$. Every interior edge point $e(x, y; t)$ is joined to $v(x)$
by the initial segment $r \mapsto \gamma_{x, y}(rt)$ ($r \in I$). Since $X$ is nonempty, $A(X)$ is
nonempty and path connected, and therefore connected. $\blacksquare$
