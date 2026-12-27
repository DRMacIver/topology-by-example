---
name: Dense set of isolated points
aliases: [dense isolated points]
role: secondary
counted: false
lean: (TopologyByExample.DenseIsolatedPoints X)
lean_invariant: TopologyByExample.DenseIsolatedPoints.invariant
forms:
  noun: a dense set of isolated points
  predicate: has a dense set of isolated points
  negation: has no dense set of isolated points
  plural: have a dense set of isolated points
  plural_negation: have no dense set of isolated points
---
## Definition

A space $X$ has a **dense set of isolated points** if every nonempty open set
contains a point $x$ for which $\{x\}$ is open in $X$.

## Motivation

Every [scattered space](../theorems/scattered-implies-dense-isolated-points.md)
has a dense set of isolated points. Each dense subset must contain all
these points, which gives the [Baire property](../theorems/dense-isolated-points-imply-baire.md).
If in addition every nowhere dense set is closed, then
[every dense set is open](../theorems/nodec-dense-isolated-points-imply-submaximal.md).
