---
name: Cone with windows, two open copies and paired poles
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.DoubleRay.Space (TopologyByExample.DoubleRay.Link.refl (TopologyByExample.WindowCone.Space TopologyByExample.WindowCone.W))
  module: TopologyByExample.Spaces.DoubleRay.Windows
forms:
  subject: the cone with windows, two open copies and paired poles
---
## Definition

Let $X$ be the [cone with open windows over an Aronszajn continuum](../aronszajn-window-cone/index.md).

Use a closed copy $b(X)$, two open wings $w_0(X),w_1(X)$ and a pair
$P_i$ of indistinguishable poles on each side $i=0,1$. Write
$C_i=w_i(X)\cup P_i$ and $D(U)=b(U)\cup w_0(U)\cup w_1(U)$.
A set is open if it has open trace on each copy, contains both
$w_i(x)$ whenever it contains $b(x)$, and contains $C_i$ whenever
it meets $P_i$. These conditions are preserved under arbitrary
unions and finite intersections. At base points the bands $D(U)$
for open $U$ form a neighbourhood base.

## Description

The [uncountable closed discrete set](countable-extent.md) in the
base survives. The space is [collectionwise Hausdorff](collectionwise-hausdorff.md)
and [contractible](contractible.md). Every continuous real function
is [constant](strongly-connected.md).
