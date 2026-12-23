---
name: Countably many continuous self-maps
aliases: []
role: secondary
counted: false
cross_ids:
  pi-base: P000138
lean: TopologyByExample.CountableEndomorphisms X
lean_invariant: TopologyByExample.Homeomorph.countableEndomorphisms_iff
forms:
  noun: countably many continuous self-maps
  predicate: has countably many continuous self-maps
  negation: has uncountably many continuous self-maps
  plural: have countably many continuous self-maps
  plural_negation: have uncountably many continuous self-maps
---
## Definition

A space $X$ has **countably many continuous self-maps** if the set of
continuous functions $X \to X$ is finite or countably infinite.

## Motivation

Constant maps are always continuous, so a space with only countably many continuous self-maps is [countable](../theorems/countable-endomorphisms-implies-countable.md). Every [finite](../theorems/finite-implies-countable-endomorphisms.md) space has the property. For infinite spaces it is a strong form of rigidity: almost no function from the space to itself is continuous. There are [infinite spaces with only countably many continuous self-maps](../spaces/kannan-fan/index.md), but no [regular](../theorems/countable-endomorphisms-regular-implies-finite.md) ones.
