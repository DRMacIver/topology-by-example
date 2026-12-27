---
name: "No infinite discrete subspace"
role: secondary
counted: false
lean: TopologyByExample.NoInfiniteDiscreteSubspace X
lean_invariant: TopologyByExample.NoInfiniteDiscreteSubspace.invariant
forms:
  noun: "no infinite discrete subspace"
  predicate: "has no infinite discrete subspace"
  negation: "has an infinite discrete subspace"
  plural: "have no infinite discrete subspace"
  plural_negation: "have an infinite discrete subspace"
---
## Definition

A space $X$ has **no infinite discrete subspace** if each subset $D$
of $X$ that is discrete in its subspace topology is finite. For such a
subset, every $x\in D$ has an open neighbourhood meeting $D$ only at $x$.

## Motivation

This strengthens
[countable spread](../theorems/no-infinite-discrete-subspace-implies-countable-spread.md). In a
[T₁ space](t1.md) it is equivalent to being Noetherian. Every
[Noetherian space has the property](../theorems/noetherian-implies-no-infinite-discrete-subspace.md)
and an increasing sequence of open sets with no repetitions in a T₁ space
[yields an infinite discrete subspace](../theorems/t1-no-infinite-discrete-subspace-imply-noetherian.md).
