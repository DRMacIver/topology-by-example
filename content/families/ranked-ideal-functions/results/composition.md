---
name: 'Discontinuity of composition on a product'
order: 12
status: lean
lean: TopologyByExample.GroupProduct.discontinuous
---
## Statement

Suppose $H,K$ are Hausdorff topological groups, $H$ is nowhere
locally compact, and some $b\ne0$ in $K$ has the following
property. Whenever $x$ is outside a closed set $F$ in $H$ there
is a continuous $f:H\to K$ with $f(x)=b$ and $f|_F=0$. Then
the compact-open topology does not make the homeomorphisms of
$H\times K$ a topological group.

## Proof

We show that composition is discontinuous at the identity pair.
Test the composite at $(0,0)$ by requiring its second coordinate
to avoid $b$. Take any finitely many compact-open conditions at
the identity, pooling the conditions on both maps. Every sufficiently
small translation in the first factor satisfies them by compactness.

Project the compact sets in these tests onto $H$ and take their
union $F$. It is compact with empty interior, so one can choose
such a translation by an $x\notin F$. The shear
$(u,v)\mapsto(u,v+f(u))$ fixes all the tested compact sets
pointwise. Translation followed by this shear sends $(0,0)$ to
$(x,b)$, violating the prescribed condition. $\blacksquare$
