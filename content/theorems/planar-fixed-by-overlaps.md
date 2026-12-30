---
name: 'Preservation of overlaps at arbitrarily small radii forces a fixed point'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_of_overlaps
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement. Suppose $f:K\to K$ is
continuous and for every $R>0$ one can assign $0<r(x)\le R$ to each
$x\in K$ so that
$$
 |x-y|<r(x)+r(y)
 \quad\Longrightarrow\quad |f(x)-f(y)|<r(f(x))+r(f(y))
$$
for all $x,y\in K$. Then $f$ has a fixed point.

## Proof

If $f$ were fixed-point-free, the
[variable-radius obstruction](planar-variable-expansion.md) would
give a positive $R$ for which every such assignment has an overlapping
pair with disjoint image discs. $\blacksquare$
