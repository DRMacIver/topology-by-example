---
name: 'Under open colouring countable spread forces countably many sites'
kind: general
axioms: [oca]
concerns:
  properties: [countable-spread, second-countable, metrizable]
status: lean
lean: TopologyByExample.LuzinResolution.countable_of_oca
---
## Statement

Assume the [Open Coloring Axiom](../axioms/oca.md), or just its
restriction to subspaces of Baire space of size at most $\aleph_1$.
For $E\subseteq[-1,1]$, if the [resolved prism](resolved-prism.md)
$X_E$ has [countable spread](../properties/countable-spread.md),
then $E$ is countable. In particular $X_E$ is
[second countable](../properties/second-countable.md) and
[metrizable](../properties/metrizable.md).

## Proof

The projection from $X_E$ to the prism is a
[fully closed map](resolved-prism-fully-closed.md). Its domain
is compact Hausdorff, hence regular Hausdorff, and its target is
second countable Hausdorff. Under open colouring
[only countably many fibres have at least three points](oca-fully-closed-three-point-fibres.md).
Each site gives such an interval fibre. Thus $E$ is countable,
and the defining product is second countable metrizable.
$\blacksquare$
