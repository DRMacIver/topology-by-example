---
name: Functionally countable
aliases: [projectively countable]
role: secondary
counted: false
lean: (TopologyByExample.FunctionallyCountable X)
lean_invariant: TopologyByExample.FunctionallyCountable.invariant
forms:
  adjective: functionally countable
  predicate: is functionally countable
  negation: is not functionally countable
  plural: are functionally countable
  plural_negation: are not functionally countable
---
## Definition

A space $X$ is **functionally countable** if every continuous function
$f\colon X\to\mathbb R$ has countable range.

## Motivation

A [strongly connected space](../theorems/strongly-connected-implies-functionally-countable.md)
allows just one value per function when it is nonempty. Allowing countably
many values still puts a restriction on whole families of functions.
For countably many continuous real functions $f_n$ there are only
[countably many tuples](../theorems/functionally-countable-joint-images.md)
$(f_n(x))_{n\in\mathbb N}$, even though a countable product of countable
sets can be uncountable.

Equivalently, every [metrizable continuous image](../theorems/functionally-countable-metrizable-images.md)
is countable. This explains the name *projectively countable*. It also
shows why [submetrizability](../theorems/functionally-countable-submetrizable-implies-countable.md)
forces a functionally countable space to be countable.
