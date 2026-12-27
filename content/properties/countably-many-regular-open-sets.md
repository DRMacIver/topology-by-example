---
name: "Countably many regular open sets"
aliases: ["finitely many regular open sets", "finite regular open algebra", "finitely many irreducible components", "finite cellularity"]
role: secondary
counted: false
lean: TopologyByExample.CountablyManyRegularOpenSets X
lean_invariant: TopologyByExample.CountablyManyRegularOpenSets.invariant
forms:
  noun: "countably many regular open sets"
  predicate: "has countably many regular open sets"
  negation: "does not have countably many regular open sets"
  plural: "have countably many regular open sets"
  plural_negation: "do not have countably many regular open sets"
---
## Definition

A space $X$ has **countably many regular open sets** if at most
countably many $U\subseteq X$ satisfy $U=\operatorname{int}\overline U$.

## Motivation

In fact such a space has only [finitely many regular open sets](../theorems/finite-regular-open-algebra.md).
The same theorem characterizes these spaces by finiteness of the family
of irreducible components and by finiteness of every pairwise disjoint
family of nonempty open sets.
