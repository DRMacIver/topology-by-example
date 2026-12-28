---
name: Small retractions off the endpoints of a finite tree
kind: general
concerns:
  properties: [fixed-point-property, arc-connected, metrizable]
status: lean
lean: TopologyByExample.Dendroids.trim
---
## Statement

Let $T$ be a [dendroid](dendroid-endpoints-exist.md) with finitely
many endpoints and let $d$ be a compatible metric. For every
$\delta>0$ there is a continuous map $r:T\to T$ satisfying
$$
r\circ r=r,\qquad d(x,r(x))<\delta\quad(x\in T)
$$
whose image contains no endpoint of $T$.

## Proof

Choose pairwise disjoint open neighbourhoods of the endpoints,
each of diameter less than $\delta$. Fix an endpoint $e$ and a
root $b\ne e$. The arcs from $b$ to the other endpoints form a
closed set missing $e$. Together with $[e,b]$ they cover $T$
by [extension to endpoints](dendroid-endpoints-exist.md).

Parametrise $[e,b]$ by $[0,1]$ starting at $e$. Choose $0<a<1$
so that the initial segment $[0,a]$ lies in the chosen neighbourhood
of $e$ and misses the other arcs. Replace $t$ on this arc by
$\max(t,a)$, leaving the rest of $T$ fixed. These formulas agree
on the closed overlap. The resulting map misses $e$, and every
moved point goes to the fixed interior point at parameter $a$.

Compose the maps for the different endpoints. Each acts within its
own neighbourhood and fixes the others, so the composite has all
the required properties. $\blacksquare$
