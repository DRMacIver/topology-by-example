---
value: true
status: lean
lean: TopologyByExample.ContinuumCube.locallyInjectivelyPathConnectedSpace
---
Let $f \in I^I$ and let $U$ be a neighbourhood of $f$. By definition of the product topology, $U$
contains a basic neighbourhood $\prod_{x \in I} V_x$ of $f$ where $V_x = I$ for all but finitely
many $x \in I$, and each $V_x$ is open in $I$. For each distinguished coordinate $x$, choose a
relatively open interval $J_x \subseteq V_x$ in $I$ (a set of the form $I \cap (a, b)$) containing
$f(x)$, and set $J_x = I$ for all other $x \in I$.

Then $W = \prod_{x \in I} J_x$ is an open neighbourhood of $f$ contained in $U$. Because every
$J_x$ is convex, for any two distinct $g, h \in W$ the coordinatewise straight-line segment
$t \mapsto (1 - t)g + t h$ stays in $W$, is continuous and injective, and (since $I$ is compact and
$I^I$ is [Hausdorff](t2.md)) is an arc in $W$ from $g$ to $h$. Hence $W$ is injectively path connected.
$\blacksquare$
