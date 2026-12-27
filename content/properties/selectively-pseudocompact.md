---
name: Selectively pseudocompact
role: secondary
counted: false
lean: (TopologyByExample.SelectivelyPseudocompactSpace X)
lean_invariant: TopologyByExample.SelectivelyPseudocompactSpace.invariant
forms:
  adjective: selectively pseudocompact
  predicate: is selectively pseudocompact
  negation: is not selectively pseudocompact
  plural: are selectively pseudocompact
  plural_negation: are not selectively pseudocompact
---
## Definition

A space $X$ is **selectively pseudocompact** if for every sequence $(U_n)$
of nonempty open sets one can choose $x_n\in U_n$ so that $(x_n)$ has a
cluster point in $X$. Every neighbourhood of this point must contain $x_n$
for infinitely many indices $n$.

## Motivation

[Countable pracompactness](../theorems/countably-pracompact-implies-selectively-pseudocompact.md)
provides a single dense set from which all these choices may be made
arbitrarily. The selective condition still guarantees
[feeble compactness](../theorems/selectively-pseudocompact-implies-feebly-compact.md),
where only the sets themselves need to cluster.
