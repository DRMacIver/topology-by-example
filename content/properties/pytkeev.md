---
name: Pytkeev property
role: secondary
lean: TopologyByExample.PytkeevSpace X
lean_invariant: TopologyByExample.Homeomorph.pytkeevSpace_iff
forms:
  noun: the Pytkeev property
  predicate: has the Pytkeev property
  negation: does not have the Pytkeev property
  plural: have the Pytkeev property
  plural_negation: do not have the Pytkeev property
---
## Definition

A space $X$ has the **Pytkeev property** if for every $A\subseteq X$
and $x\in\overline A\setminus A$ there is a sequence of infinite
subsets $B_n$ of $A$ such that each neighbourhood of $x$ contains
some $B_n$.

## Motivation

The Pytkeev property says that a point in the closure of a set, but outside the set, is approached by countably many infinite subsets of it. It holds in every [T₁ Fréchet–Urysohn](../theorems/frechet-urysohn-t1-implies-pytkeev.md) space, where one can use the tails of a convergent sequence, and it implies [countable tightness](../theorems/pytkeev-implies-countable-tightness.md) and the [Reznichenko property](../theorems/pytkeev-implies-reznichenko.md). The [space of continuous functions from the Cantor set to $\{0,1\}$](../spaces/cp-bool-cantor/index.md), with the topology of pointwise convergence, has the Reznichenko property but not the Pytkeev property.

## Notes

The [clopen cover criterion](../theorems/pointwise-pytkeev-clopen.md)
tests the property for spaces of continuous functions with pointwise
convergence on a zero-dimensional domain.
