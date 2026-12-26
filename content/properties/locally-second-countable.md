---
name: "Locally second countable"
role: secondary
counted: false
lean: TopologyByExample.LocallySecondCountableSpace X
lean_invariant: TopologyByExample.LocallySecondCountableSpace.invariant
forms:
  adjective: "locally second countable"
  predicate: "is locally second countable"
  negation: "is not locally second countable"
  plural: "are locally second countable"
  plural_negation: "are not locally second countable"
---
## Definition

A space is **locally second countable** if each point has a
[second countable](second-countable.md) neighbourhood with its subspace topology.

## Motivation

A countable base near a point gives a
[countable neighbourhood base there](../theorems/locally-second-countable-implies-first-countable.md).
In a [Lindelöf space](../theorems/locally-second-countable-lindelof-implies-second-countable.md),
countably many second countable open neighbourhoods cover the space. The union
of their countable bases is a countable base for the space.
In a regular space, second countable neighbourhoods give
[pseudometrizable neighbourhoods](../theorems/regular-locally-second-countable-implies-locally-pseudometrizable.md).
