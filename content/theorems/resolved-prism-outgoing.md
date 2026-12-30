---
name: 'Maps from products of resolved prisms to spaces with a Gδ diagonal'
kind: general
concerns:
  properties: [gdelta-diagonal, contractible, compact, t2]
status: lean
lean: TopologyByExample.LuzinResolution.Products.deformation
---
## Statement

Let $X$ be any product of [resolved prisms](resolved-prism.md)
and let $Y$ have a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md).
Every continuous map $X\to Y$ is nullhomotopic.

More generally let $K$ be compact Hausdorff and $f:K\times X\to Y$
continuous. Let $a\in X$ be the point with projection $(0,0,1)$
in every factor. There is a homotopy from $f$ to
$(k,p)\mapsto f(k,a)$, keeping the values on $K\times\{a\}$
fixed and leaving each already constant slice unchanged.

## Proof

Write the diagonal of $Y$ as $\bigcap_n U_n$ for open $U_n$.
For each $n$, the pairs $(p,q)\in X^2$ for which
$(f(k,p),f(k,q))\notin U_n$ for some $k\in K$ form a compact
set disjoint from the diagonal. Indeed, this set is the projection
of a closed subset of $K\times X^2$.

As in [cubical approximation](resolved-prism-cubical-approximation.md),
all prism projections together with finitely many additional fibre
coordinates distinguish every pair in this compact set. Take
the union of the lists over $n$ and write $Q$ for the resulting
coordinate projection. Whenever $Q(p)=Q(q)$ we have
$f(k,p)=f(k,q)$ for every $k$.

Thus $f$ factors continuously through $(k,p)\mapsto(k,Q(p))$.
This is a quotient map onto its image since its domain is compact
and its target is Hausdorff. Use the [push](resolved-prism-push.md)
in each factor for its selected countable list. The map
$(s,p)\mapsto Q(P_s(p))$ is continuous including at zero. Hence
$$
(s,k,p)\longmapsto f(k,P_s(p))
$$
is a homotopy. At $s=1$ all heights are one. On these top faces
scale $t$ and $u$ linearly to zero, continuing the homotopy to
$f(k,a)$. Both motions fix $a$. Each slice in which $f$ is already
constant keeps its value throughout. $\blacksquare$
