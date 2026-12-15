---
name: Finite-dimensional hyperconnected spaces have countable extent
kind: implication
hypotheses: [hyperconnected, finite-dimensional]
conclusion: countable-extent
status: lean
lean: TopologyByExample.countableExtent_of_preirreducible_finiteDimensional
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md)
[hyperconnected](../properties/hyperconnected.md) space has
[countable extent](../properties/countable-extent.md).

## Proof

In fact, if the dimension is at most $n$, no closed discrete subset
contains $n+2$ distinct points. Suppose we could choose that many.
Every subset of a closed discrete set is closed, so for each chosen point
we can take the open complement of the other $n+1$ points. These sets
cover the space. Each chosen point belongs to just one member of the cover,
so every open shrinking that covers the space still has $n+2$ nonempty
members. By hyperconnectedness they have a common point. This contradicts
the existence of a shrinking of multiplicity at most $n+1$. $\blacksquare$
