---
name: 'A fixed-point-free self-map of the midpoint section'
kind: general
concerns:
  properties: [fixed-point-property, contractible]
status: lean
lean: TopologyByExample.LuzinResolution.Midpoint.no_fixed
---
## Statement

If the [resolved prism](resolved-prism.md) has a site $x\in[-1,1]$,
its [midpoint section](resolved-prism-midpoint-section.md) fails
the [fixed-point property](../properties/fixed-point-property.md).

## Proof

The continuous function
$$
d(p)=v(p)+|t(p)-x|+|z_x(p)-1|
$$
is strictly positive on the section. A zero would be the omitted
endpoint $z_x=1$ of the fibre above $(x,0,0)$.

For $0<r\le1$ write $\gamma(r)$ for the lift of $(x,r,r)$.
The defining equation gives $z_x(\gamma(r))=1$, so
$d(\gamma(r))=r$. These lifts depend continuously on $r$ by
positivity of the height. The self-map
$$
p\longmapsto \gamma(\min(1,d(p)/2))
$$
strictly decreases $d$ and therefore has no fixed point.
$\blacksquare$
