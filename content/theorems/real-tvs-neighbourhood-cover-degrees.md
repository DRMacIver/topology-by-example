---
name: 'Six covering bounds from one neighbourhood in a real topological vector space'
kind: general
concerns:
  properties: [real-tvs-topology, lindelof, weakly-lindelof, almost-lindelof, almost-hereditarily-lindelof, strongly-star-lindelof, star-lindelof]
status: lean
lean: TopologyByExample.RealVectorTopologySpace.degrees_le_neighbourhood
---
## Statement

For every neighbourhood $S$ of a point $x$ in a
[real topological vector space](../properties/real-tvs-topology.md)
$X$, the inequality $d(X)\leq d(S)$ holds for each of the following
cardinal functions $d$, taken with the lower bound $\aleph_0$.

* [Lindelöf degree](lindelof-degree-unions-of-images.md)
* [Weak Lindelöf degree](weak-lindelof-degree-unions-of-images.md)
* [Almost Lindelöf degree](almost-lindelof-degree-unions-of-images.md)
* [Almost hereditary Lindelöf degree](almost-hereditary-lindelof-degree-unions-of-images.md)
* [Weak extent](weak-extent-unions-of-images.md)
* [Star-Lindelöf degree](star-lindelof-degree-unions-of-images.md)

## Proof

For every positive integer $n$ use the continuous map
$f_n:S\to X$ given by $f_n(y)=x+n(y-x)$. For any $z\in X$ the
points $x+(z-x)/n$ tend to $x$, so one lies in $S$ and maps to
$z$ under the corresponding $f_n$. The images therefore cover
$X$. Apply the respective bounds for unions of continuous images. $\blacksquare$
