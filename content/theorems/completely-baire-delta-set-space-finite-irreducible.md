---
name: 'Irreducible closed sets in completely Baire $\Delta$-spaces'
kind: general
concerns: {properties: [completely-baire, delta-set-space, hyperconnected]}
status: lean
lean: TopologyByExample.CompletelyBaire.finite_irreducible_of_deltaSet
---
## Statement

In a [completely Baire](../properties/completely-baire.md)
[$\Delta$-space](../properties/delta-set-space.md)
every irreducible closed set is finite.

## Proof

Otherwise choose distinct points $x_n$ of an infinite irreducible
closed set $F$. The tails $\{x_k:k\ge n\}$ decrease to the empty set.
The $\Delta$ property gives open sets containing the respective tails
with empty intersection.

The traces of these open sets on $F$ are nonempty, hence dense by
irreducibility. This contradicts the Baire property of $F$. $\blacksquare$
