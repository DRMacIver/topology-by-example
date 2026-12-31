---
name: Has a nonempty compact set of countable character
role: secondary
counted: false
lean: (TopologyByExample.HasCompactSetOfCountableCharacter X)
lean_invariant: TopologyByExample.HasCompactSetOfCountableCharacter.invariant
forms:
  noun: nonempty compact set of countable character
  predicate: has a nonempty compact set of countable character
  negation: has no nonempty compact set of countable character
  plural: have a nonempty compact set of countable character
  plural_negation: have no nonempty compact set of countable character
---
## Definition

A space $X$ **has a nonempty compact set of countable character** if
there is a nonempty compact subset $K$ of $X$ with a countable family
of open neighbourhoods such that every open neighbourhood of $K$
contains a member of the family.

## Motivation

One [isolated point](../theorems/isolated-point-compact-countable-character.md)
suffices. In a [homogeneous space](../theorems/homogeneous-compact-countable-character.md)
one such compact set gives [pointwise countable type](pointwise-countable-type.md)
by moving it through any prescribed point. For a Hausdorff topological
group the existence of such a compact set is called *featheredness*.
The [words of finite sets](../spaces/finite-set-words/index.md) form a
locally compact space with no such compact set.
