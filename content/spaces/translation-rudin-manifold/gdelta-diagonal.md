---
value: true
status: lean
lean: TopologyByExample.RudinDiagonal.gdelta
---
## Proof

The collapse $p$ is continuous in every [chart](locally-n-euclidean.md).
The set $E=\{(z,w):p(z)=p(w)\}$ is a $G_\delta$, since it is the
inverse image of the diagonal of the metric space $J\times\mathbb R$.

For each $n\ge 1$ let $V_n$ be the set of pairs lying in some common
chart with parameters $(x,s)$ and $(x',t)$ satisfying
$|h(s)-h(t)|<1/n$. This set is open since each chart is an open
embedding. It contains the diagonal.

Distinct points of $E$ viewed as a pair must lie on one lower fibre,
say at $(x,-u)$ and $(x,-v)$. In any common chart the change to the
central chart at $x$ is a translation in the $h$-coordinate.
Consequently $|h(s)-h(t)|=|h(u)-h(v)|>0$ for every representation of
this pair. It is excluded by some $V_n$, and
$\Delta_M=E\cap\bigcap_{n\ge 1}V_n$. $\blacksquare$
