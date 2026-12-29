---
name: Pointwise countable type
role: secondary
counted: false
lean: (TopologyByExample.PointwiseCountableType X)
lean_invariant: TopologyByExample.PointwiseCountableType.invariant
forms:
  adjective: of pointwise countable type
  predicate: is of pointwise countable type
  negation: is not of pointwise countable type
  plural: are of pointwise countable type
  plural_negation: are not of pointwise countable type
---
## Definition

A space $X$ is **of pointwise countable type** if each point of $X$
belongs to a compact set $K$ of countable character in $X$. Thus there
are countably many open neighbourhoods of $K$ such that each open
neighbourhood of $K$ contains one of them.

## Motivation

A [first countable](../theorems/first-countable-implies-pointwise-countable-type.md)
space can use singletons, and a space of
[countable type](../theorems/countable-type-implies-pointwise-countable-type.md)
can enlarge any compact set. The
[Cantor space with discrete fibres](../spaces/cantor-discrete-fibres/index.md)
is first countable yet fails the latter condition. The space of
[rational intervals over Cantor space](../spaces/cantor-intervals/index.md)
does the same and is locally compact.
Pointwise countable type suffices to turn
[$k$-Menger selection into hemicompactness](../theorems/pointwise-countable-type-k-menger-hemicompact.md).
