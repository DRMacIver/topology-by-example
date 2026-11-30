---
name: The apex has a neighbourhood base of path connected sets
status: lean
lean: TopologyByExample.ConeLexicographicSquare.hasBasis_nhds_infty_isPathConnected
order: 1
---
## Statement

Every neighbourhood of the apex $v$ contains a path connected neighbourhood of $v$.

## Proof

The sets $H_r$, $0 \le r < 1$, form a neighbourhood base at $v$ (see the
definition of the space), so it suffices to show that each $H_r$ is path
connected. For $p \in L$ let $\rho_p : [0, 1] \to K$ be the *ray* over $p$:
$\rho_p(s) = (p, s)$ for $s < 1$ and $\rho_p(1) = v$. It is continuous: on $[0, 1)$
it is continuous into $Z$, which is open in $K$, and at $1$ the preimage of $H_r$
is $(r, 1]$, so $\rho_p(s) \to v$ as $s \to 1$.

Let $(p, t) \in H_r$, so $t > r$. The map $s \mapsto \rho_p(\max(t, s))$ is a path
from $(p, t)$ to $v$, and all its values have height at least $t > r$, so it lies
in $H_r$. So every point of $H_r$ is joined to $v$ in $H_r$, and any two points of
$H_r$ are joined in $H_r$ through $v$. $\blacksquare$
