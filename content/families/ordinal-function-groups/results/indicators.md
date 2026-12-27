---
name: 'A closed discrete family of initial segments'
order: 3
status: lean
lean: TopologyByExample.OrdinalFunction.initial_family
---
## Statement

Fix $y\in G\setminus\{0\}$. For $i<\kappa$ let $p_i$ be $y$ on
$[0,i]$ and zero elsewhere. The $p_i$ are distinct and every
subfamily is closed in $H_\alpha(G)$.

## Proof

Each $p_i$ is continuous since $[0,i]$ is clopen. If $i<j$, the
values at $j$ distinguish $p_i$ from $p_j$.

Let $f$ be in the closure of a subfamily. At every point $f$ must
take one of the two values $0,y$, since this set is closed.
Also $f(0)=y$ and $f(\kappa)=0$. For $s<t$ no $p_i$ has the
value pair $(0,y)$ at $(s,t)$. The other three pairs form a closed
set, so $f$ has no such pair either. Hence $f^{-1}\{y\}$ is a
nonempty closed initial segment missing $\kappa$. By compactness it
has a maximum $i$, so $f=p_i$. Only $p_i$ has values $y,0$ at
$i,i+1$ respectively. Testing these two coordinates shows that
$p_i$ belongs to the chosen subfamily. $\blacksquare$
