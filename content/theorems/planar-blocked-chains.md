---
name: 'A detour obstruction in an open neighbourhood excludes short-step chains'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property, path-connected]
status: lean
lean: TopologyByExample.PlanarLipschitz.Blocked.no_chain
---
## Statement

Let $K\subseteq\mathbb C$, let $a,r>0$ and put
$U_t=\{z:\operatorname{dist}(z,K)<t\}$. Call two points $p,q\in K$
*blocked at scale $r$ and radius $a$* if there is no path from
$p$ to $q$ in either
$$
 U_{r/2}\cap B(p,a),\qquad U_{r/2}\cap B(q,a).
$$
An *$r$-chain* is a finite sequence with consecutive distances
strictly below $r$. A blocked pair admits no $r$-chain between its
endpoints in $K\cap B(p,a)$ or in $K\cap B(q,a)$.

## Proof

Join consecutive vertices by straight segments. Each segment is
contained in the chosen ball by convexity. Every point of the segment
lies at distance at most half the segment length from one endpoint,
so the polygonal path stays in $U_{r/2}$. This contradicts the
blocking condition. A chain with one vertex gives the same
contradiction using a constant path. $\blacksquare$
