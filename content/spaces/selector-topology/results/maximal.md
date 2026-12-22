---
name: Existence of a maximal family of partial selectors
order: 1
status: lean
lean: TopologyByExample.SelectorTopology.maximal
---
## Statement

There is an inclusion-maximal family of [partial selectors](../index.md)
whose distinct members have finite intersection.

## Proof

Order all such families by inclusion. The empty family belongs to this
order, and the union of any chain is an upper bound. Indeed, any two
members of the union occur together in a single family in the chain.
Zorn's lemma gives a maximal family. $\blacksquare$
