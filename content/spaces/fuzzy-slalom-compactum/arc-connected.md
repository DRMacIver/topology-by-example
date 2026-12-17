---
value: true
status: lean
lean: TopologyByExample.FuzzySlalom.arcConnected
lean_proof: "@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _ TopologyByExample.FuzzySlalom.arcConnected inferInstance"
---
For fuzzy small slaloms $f, g$ and $t \in [0, 1]$, both $\min(f, g)$ and
$\min(g, \min(1, f + t))$ remain supported in the bounding small slalom of $f$ or $g$ and commute
with taking infima over each $A_\alpha$. By continuity and density, $X$ is closed under
coordinatewise $\min(x, y)$ and $\operatorname{slide}(x, y, t)(p) = \min(y(p), \min(1, x(p) + t))$.
Whenever $x \le y$ coordinatewise and $x \neq y$, setting $T = \sup_p (y(p) - x(p)) \in (0, 1]$,
the map $s \mapsto \operatorname{slide}(x, y, sT)$ is a continuous injection $[0, 1] \to X$ from
$x$ to $y$. Any two points $a, b \in X$ are joined by arcs via $z = \min(a, b) \in X$, and hence
by a single arc. $\blacksquare$
