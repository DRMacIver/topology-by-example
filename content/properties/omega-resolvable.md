---
name: "ω-resolvable"
aliases: ["countably resolvable"]
role: secondary
counted: false
lean: (TopologyByExample.OmegaResolvableSpace X)
lean_invariant: TopologyByExample.OmegaResolvableSpace.invariant
forms:
  adjective: "ω-resolvable"
  predicate: "is ω-resolvable"
  negation: "is not ω-resolvable"
  plural: "are ω-resolvable"
  plural_negation: "are not ω-resolvable"
---
## Definition

A space $X$ is **ω-resolvable** if there is a sequence
$(D_n)_{n\in\mathbb N}$ of pairwise disjoint dense subsets of $X$.
Equivalently, one can colour the points with natural numbers so
that every nonempty open set contains points of every colour.
To pass to such a colouring, assign any unused points to $D_0$.

## Motivation

Taking two colours gives [resolvability](../theorems/omega-resolvable-implies-resolvable.md).
A two-point indiscrete space is
[resolvable](../theorems/nondegenerate-indiscrete-implies-resolvable.md)
but cannot contain infinitely many disjoint nonempty sets.
At [countable π-character](../theorems/omega-resolvable-countable-pi-character-test.md)
the exact condition for ω-resolvability is that every nonempty
open set be infinite. A [Δ-space](../theorems/delta-set-space-omega-resolvable-imply-meagre.md)
that is ω-resolvable is necessarily meagre.
