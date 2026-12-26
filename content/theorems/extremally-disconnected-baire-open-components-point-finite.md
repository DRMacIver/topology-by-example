---
name: Point-finite open families in extremally disconnected Baire spaces with open components
kind: general
concerns:
  properties: [extremally-disconnected, baire, open-components, countably-metacompact, countably-paracompact]
status: lean
lean: TopologyByExample.BaireComponents.locallyFinite
---
## Statement

In an [extremally disconnected](../properties/extremally-disconnected.md)
[Baire space](../properties/baire.md) $X$ with [open components](../properties/open-components.md),
a family $(V_i)_{i\in I}$ of open sets is [locally finite](../properties/paracompact.md)
if each point belongs to $V_i$ for only finitely many indices $i$.

## Proof

Fix a component $C$. Whenever $V_i$ meets $C$, its closure is both open and closed
and hence [contains $C$](preconnected-subset-clopen.md).
Thus $V_i \cup (X \setminus C)$ is dense in $X$ and is open since $C$ is closed.

If infinitely many indices gave sets meeting $C$, choose a countably infinite set $J$
of such indices. By the Baire property the intersection
$$
\bigcap_{i\in J} \bigl(V_i \cup (X \setminus C)\bigr)
$$
is dense, so it meets the nonempty open set $C$. A point of this intersection
in $C$ would belong to every $V_i$ for $i \in J$, a contradiction.
Thus $C$ is a neighbourhood of each of its points meeting $V_i$
for only finitely many indices $i$. $\blacksquare$
