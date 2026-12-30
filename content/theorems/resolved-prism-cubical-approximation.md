---
name: 'Approximating products of resolved prisms by retractions onto cubes'
kind: general
concerns:
  properties: [compact, t2, finite-dimensional, fixed-point-property]
status: lean
lean: TopologyByExample.LuzinResolution.Products.cubical
---
## Statement

Let $X=\prod_{i\in I} X_{E_i}$ be any product of
[resolved prisms](resolved-prism.md), with no restriction on the
site sets. For every open neighbourhood $R$ of the diagonal in
$X\times X$ there is a retraction $r:X\to X$ onto a copy of
$([0,1]^3)^I$ with $(p,r(p))\in R$ for all $p\in X$.

## Proof

Retain the prism projections in every factor. Finitely many
additional coordinates $z_{i,x}$ suffice to distinguish all pairs
outside $R$. Indeed, among these pairs the ones agreeing on all
projections form a compact set. The open sets where a single
$z_{i,x}$ differs cover it, so take a finite subcover.
Write $Q$ for the map retaining the projections and these
additional coordinates.

In each factor use the [push](resolved-prism-push.md) for the
selected sites in that factor. Write $P_s$ for the resulting map
of $X$. Then $(s,p)\mapsto Q(P_s(p))$ is continuous even at time
zero. Consequently the set
$$
\{(s,p,q)\in[0,1]\times X^2:
   (p,q)\notin R,\ Q(P_s(p))=Q(q)\}
$$
is compact. Its projection onto the time interval is closed and
omits zero by the choice of $Q$. Choose $s$ strictly between zero
and one outside that projection. Taking $q=P_s(p)$ gives
$(p,P_s(p))\in R$ for every $p$.

The map $P_s$ is a continuous retraction onto the product of
slabs $v\ge s^2$. On each slab the coordinates
$(t,u/v,v)$ give a homeomorphism onto
$[-1,1]^2\times[s^2,1]$, a three-dimensional cube. $\blacksquare$
