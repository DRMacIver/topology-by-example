---
name: Step functions with labels in the dyadic double group up to translation
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.StepDyadic.nonempty}
  - {condition: finite-rational-homology, status: lean, lean: TopologyByExample.StepDyadic.finiteRational}
lean:
  type: TopologyByExample.StepDyadic.Space
  module: TopologyByExample.Spaces.StepDyadic
forms:
  subject: the space of step functions with labels in the dyadic double group up to translation
---
## Definition

Let $W$ be the [fundamental group of the dyadic double](../dyadic-double/index.md).
Take the group $E$ of functions $[0,1)\to W$ constant on the intervals
of some finite partition into half-open intervals $[a,b)$. Use pointwise
multiplication and the metric
$$
d(f,g)=\lambda\{t\in[0,1):f(t)\ne g(t)\},
$$
where $\lambda$ is Lebesgue measure. A disagreement persists on an
interval of positive length, and the triangle inequality follows by
inclusion of disagreement sets. Both left and right multiplication
preserve distance. Inversion preserves it too, so $E$ is a topological
group.

Identify two functions when one is obtained from the other by left
multiplication by a constant function. Give $X=W\backslash E$ the
quotient topology. Write $p:E\to X$ for the projection.

## Description

This [homogeneous](homogeneous.md), [metrizable](metrizable.md) space
is [locally contractible](locally-contractible.md) and [aspherical](aspherical.md).
Its [fundamental group](results/fundamental-group.md) is
[finitely generated](finitely-generated-fundamental-group.md), but its
[second homology](finitely-generated-homology.md) is not.
