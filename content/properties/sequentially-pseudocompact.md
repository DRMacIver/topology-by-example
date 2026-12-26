---
name: Sequentially pseudocompact
role: secondary
counted: false
lean: (TopologyByExample.SequentiallyPseudocompactSpace X)
lean_invariant: TopologyByExample.SequentiallyPseudocompactSpace.invariant
forms:
  adjective: sequentially pseudocompact
  predicate: is sequentially pseudocompact
  negation: is not sequentially pseudocompact
  plural: are sequentially pseudocompact
  plural_negation: are not sequentially pseudocompact
---
## Definition

A space $X$ is **sequentially pseudocompact** if for each sequence
$(U_n)$ of nonempty open sets there are a point $x\in X$ and
a subsequence $(U_{n_k})$ such that every neighbourhood of $x$ meets
$U_{n_k}$ for all but finitely many $k$.

## Motivation

The same subsequence works for every neighbourhood, even if the point has
no countable local base. This makes it possible to pass to
[arbitrary products](../theorems/sequentially-pseudocompact-products.md)
and to preserve [feeble compactness in a product](../theorems/product-feebly-compact-sequentially-pseudocompact.md)
with a feebly compact factor.
