---
name: 'A short segment controls signs on a larger exterior'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.Bearings.negative_of_overlap
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md).
Write $U_t$ for its open $t$-neighbourhood and $E_t$ for the
[exterior component](planar-exterior-component.md) of $U_t$.
Take [normalised arguments](planar-exterior-arguments.md) $L_p$
outside $U_\eta$, with normalising point $o$.

Suppose $\eta\le s\le1$, $p,q\in K$, $z\in E_s$ and
$$
 |p-q|<2s,\qquad |p-q|<b\le\min(|z-p|,|o-p|).
$$
Then $|L_p(z)-L_q(z)|<1/4$.

## Proof

The same functions are normalised arguments outside $U_s$ because
$U_\eta\subseteq U_s$ and $o\notin U_s$. The straight segment
from $p$ to $q$ lies inside $U_s$, since each point of the segment
is at distance at most $|p-q|/2$ from an endpoint. It stays inside
$B(p,b)$ as well. Apply the [sign test](planar-exterior-sign.md)
on the connected set $E_s$ with this segment as path.
$\blacksquare$
