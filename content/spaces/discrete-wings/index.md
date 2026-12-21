---
name: Discrete real line with two open copies and paired poles
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.DoubleRay.Space (TopologyByExample.DoubleRay.Link.refl (WithDiscreteTopology ℝ))
  module: TopologyByExample.Spaces.DiscreteWings
forms:
  subject: the discrete real line with two open copies and paired poles
---
## Definition

Take three disjoint copies of the [discrete real line](../discrete-reals/index.md),
a base with points $b(x)$ and two wings with points $w_i(x)$ for
$i=0,1$. To each wing add two poles, forming a cap $C_i$. Write
$D_x=\{b(x),w_0(x),w_1(x)\}$.

A set is open if it contains $D_x$ whenever it contains $b(x)$
and contains $C_i$ whenever it contains a pole of that cap.
Both conditions are preserved by arbitrary unions and intersections.
The least neighbourhoods are the bands $D_x$ at base points, the
caps at poles and singletons at wing points.

## Description

At most two members of any open cover [cover both wings](weakly-lindelof.md).
The base is an [uncountable closed discrete subspace](countable-extent.md).
Permuting the coordinates on all three copies simultaneously gives
[only finitely many orbits](finitely-many-orbits.md).
