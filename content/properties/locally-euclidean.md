---
name: Locally Euclidean
role: secondary
counted: false
cross_ids:
  pi-base: P000122
lean: TopologyByExample.LocalModels.Variable false X
lean_invariant: TopologyByExample.LocalModels.variable_iff
forms:
  adjective: locally Euclidean
  predicate: is locally Euclidean
  negation: is not locally Euclidean
  plural: are locally Euclidean
  plural_negation: are not locally Euclidean
---
## Definition

A space is **locally Euclidean** if each point has an open
neighbourhood homeomorphic to an open subset of $\mathbb R^n$ for some
integer $n\ge 0$. The dimension may depend on the point.

## Motivation

Every point of a locally Euclidean space has a neighbourhood like some $\mathbb R^n$, where $n$ may depend on the point. The space is therefore [locally metrizable](../theorems/locally-euclidean-implies-locally-metrizable.md), [locally contractible](../theorems/locally-euclidean-implies-locally-contractible.md) and [weakly locally compact](../theorems/locally-euclidean-implies-weakly-locally-compact.md). Global properties do not follow. The [line with two origins](../spaces/line-two-origins/index.md) is not Hausdorff, and the [long line](../spaces/long-line/index.md) is Hausdorff but not second countable, which is why the definition of a [topological manifold](topological-manifold.md) includes both conditions.
