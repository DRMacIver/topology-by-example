---
name: 'Has a locally countable base'
role: secondary
counted: false
lean: (TopologyByExample.HasLocallyCountableBase X)
lean_invariant: TopologyByExample.HasLocallyCountableBase.invariant
forms:
  noun: 'locally countable base'
  predicate: 'has a locally countable base'
  negation: 'has no locally countable base'
  plural: 'have a locally countable base'
  plural_negation: 'have no locally countable base'
---
## Definition

A space $X$ has a **locally countable base** if it has a base
$\mathcal B$ such that each point of $X$ has a neighbourhood
meeting at most countably many members of $\mathcal B$.

## Motivation

Restricting this base to a suitable neighbourhood gives
[local second countability](../theorems/locally-countable-base-implies-locally-second-countable.md).
In a [locally separable space](../theorems/point-countable-base-locally-separable-imply-locally-countable-base.md)
it suffices that the base be point-countable. The members meeting a
separable neighbourhood can all be found by looking at a countable dense
subset of it. When the space is
[connected](../theorems/locally-countable-base-connected-imply-second-countable.md),
a locally countable base already implies second countability.
