---
value: true
status: lean
lean: TopologyByExample.RigidTreeRefinement.rigid
---
Let $f$ be a continuous injection of the space into itself, and let $x$ be a nonempty word. Every
open set containing $x$ contains $xd$ for $u_x$-almost all $d$, so the children $xd$ converge to
$x$ along $u_x$. Hence the words $f(xd)$ converge to $f(x)$ along $u_x$, also in the coarser
topology of the [rigid tree layer](../rigid-tree-layer/index.md), and $f(xd) \neq f(x)$ by
injectivity. The [argument for the layer](../rigid-tree-layer/rigid.md) shows that this forces
$f(x) = x$. Finally, if $f(\varnothing) = w \neq \varnothing$, then $f(w) = w = f(\varnothing)$,
contradicting injectivity. So $f$ is the identity, and in particular the space is
rigid. $\blacksquare$
