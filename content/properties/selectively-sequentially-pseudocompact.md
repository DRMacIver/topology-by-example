---
name: Selectively sequentially pseudocompact
role: secondary
counted: false
lean: (TopologyByExample.SelectivelySequentiallyPseudocompactSpace X)
lean_invariant: TopologyByExample.SelectivelySequentiallyPseudocompactSpace.invariant
forms:
  adjective: selectively sequentially pseudocompact
  predicate: is selectively sequentially pseudocompact
  negation: is not selectively sequentially pseudocompact
  plural: are selectively sequentially pseudocompact
  plural_negation: are not selectively sequentially pseudocompact
---
## Definition

A space $X$ is **selectively sequentially pseudocompact** if given any
sequence $(U_n)$ of nonempty open sets, one can choose $x_n\in U_n$
so that the sequence $(x_n)$ has a convergent subsequence in $X$.

## Motivation

The choices give both [a cluster point of selected points](../theorems/selectively-sequentially-pseudocompact-implies-selectively-pseudocompact.md)
and [eventual neighbourhood intersections](../theorems/selectively-sequentially-pseudocompact-implies-sequentially-pseudocompact.md)
along a subsequence of the open sets. In
[first-countable spaces](../theorems/first-countable-feebly-compact-imply-selectively-sequentially-pseudocompact.md)
feeble compactness suffices. The condition is also preserved by
[arbitrary products](../theorems/selectively-sequentially-pseudocompact-products.md).
