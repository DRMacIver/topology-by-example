---
value: true
status: lean
lean: instance
---
## Proof

We show that $A(X)$ is path connected, hence connected. For every directed edge $(x, y) \in E(X)$,
define $\gamma_{x,y} : [0, 1] \to A(X)$ by $\gamma_{x,y}(0) = v(x)$, $\gamma_{x,y}(1) = v(y)$, and
$\gamma_{x,y}(t) = e(x, y; t)$ for $t \in (0, 1)$. For any open $W \subseteq A(X)$, the preimage
$\gamma_{x,y}^{-1}(W)$ is open in $[0, 1]$: interior points have open neighbourhoods in $(0, 1)$ by
condition (2), while $0$ and $1$ (when mapped into $W$) have open intervals $[0, \varepsilon)$ and
$(1 - \varepsilon, 1]$ inside $\gamma_{x,y}^{-1}(W)$ by condition (3). Thus $\gamma_{x,y}$ is a
path from $v(x)$ to $v(y)$.

Any two vertices are joined by a constant path or by $\gamma_{x,y}$, and every edge point
$e(x, y; t)$ is joined to $v(x)$ by the rescaled path $r \mapsto \gamma_{x,y}(rt)$ ($r \in [0, 1]$).
Concatenating paths joins any two points of $A(X)$, so $A(X)$ is path connected and therefore
connected. $\blacksquare$
