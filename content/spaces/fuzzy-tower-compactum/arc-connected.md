---
value: true
status: lean
lean: TopologyByExample.FuzzyTower.arcConnected
lean_proof: "@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _ TopologyByExample.FuzzyTower.arcConnected inferInstance"
---
For finitely supported functions $f, g : \mathbb{N} \to [0, 1]$ and $t \in [0, 1]$, pointwise
maximum and the operation $h(n) = \max(f(n), \max(0, g(n) - t))$ commute with taking suprema over
each $T_\alpha$. By continuity and density, $X$ is closed under coordinatewise $\max(x, y)$ and
under $\operatorname{slide}(x, y, t)(p) = \max(x(p), \max(0, y(p) - t))$. Whenever $x \le y$
coordinatewise and $x \neq y$, setting $T = \sup_p (y(p) - x(p)) \in (0, 1]$, the map
$s \mapsto \operatorname{slide}(x, y, (1 - s)T)$ is a continuous injection $[0, 1] \to X$ from $x$
to $y$. Any two points $a, b \in X$ are therefore joined by arcs via $z = \max(a, b) \in X$, and
hence by a single arc. $\blacksquare$
