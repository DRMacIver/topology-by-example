---
name: Feebly compact
role: secondary
counted: false
lean: (TopologyByExample.FeeblyCompactSpace X)
lean_invariant: TopologyByExample.FeeblyCompactSpace.invariant
forms:
  adjective: feebly compact
  predicate: is feebly compact
  negation: is not feebly compact
  plural: are feebly compact
  plural_negation: are not feebly compact
---
## Definition

A space $X$ is **feebly compact** if for every sequence $(U_n)_{n\in\mathbb N}$ of nonempty open sets in $X$
there is a point $x$ such that each neighbourhood of $x$ meets $U_n$ for infinitely many indices $n$.

## Motivation

Feeble compactness lies between [countable compactness](../theorems/countably-compact-implies-feebly-compact.md)
and [pseudocompactness](../theorems/feebly-compact-implies-pseudocompact.md).
It has a useful [covering criterion](../theorems/feebly-compact-countable-covers.md).
Every countable open cover must have a finite subfamily with dense union.
In [quasi-regular spaces](../theorems/feebly-compact-quasi-regular-implies-baire.md)
this much compactness suffices for the Baire category theorem.
