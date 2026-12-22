---
name: Step functions with induced labels up to translation
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.StepInduced.nonempty}
lean:
  type: TopologyByExample.StepInduced.Space
  module: TopologyByExample.Spaces.StepInduced
forms:
  subject: the space of step functions with induced labels up to translation
---
## Definition

Let $W$ be the [induced group](../stage-induced-labels/index.md).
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

This [homogeneous](homogeneous.md), [metrizable](metrizable.md) space is
[countable-dimensional](countable-dimensional.md) and
[locally contractible](locally-contractible.md). It is
[aspherical](aspherical.md) and [acyclic](acyclic.md), yet its
[fundamental group](results/fundamental-group.md) contains
[an involution](torsion-free-fundamental-group.md).
