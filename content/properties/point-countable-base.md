---
name: 'Has a point-countable base'
role: secondary
counted: false
lean: (TopologyByExample.HasPointCountableBase X)
lean_invariant: TopologyByExample.HasPointCountableBase.invariant
forms:
  noun: 'point-countable base'
  predicate: 'has a point-countable base'
  negation: 'has no point-countable base'
  plural: 'have a point-countable base'
  plural_negation: 'have no point-countable base'
---
## Definition

A space $X$ has a **point-countable base** if it has a base
$\mathcal B$ such that $\{U\in\mathcal B:x\in U\}$ is countable
for every $x\in X$.

## Motivation

The basic neighbourhoods of each point give
[first countability](../theorems/point-countable-base-implies-first-countable.md).
Choosing one base that works throughout the space also gives
[point-countable refinements](../theorems/point-countable-base-implies-meta-lindelof.md)
of arbitrary open covers. On a
[separable space](../theorems/point-countable-base-separable-imply-second-countable.md)
the whole base is countable, since each nonempty member meets a
fixed countable dense set.
