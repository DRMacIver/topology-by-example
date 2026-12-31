---
name: Meagre nodec spaces of countable extent are countable
kind: implication
hypotheses: [nodec, countable-extent, ~second-category]
conclusion: countable
status: lean
lean: TopologyByExample.NodecSpace.countable_of_meagre
lean_proof: TopologyByExample.NodecSpace.countable_of_meagre h1 h2 (not_not.mp h3)
---
## Statement

A [nodec](../properties/nodec.md) space of
[countable extent](../properties/countable-extent.md) that is
[meagre in itself](../properties/second-category.md) is
[countable](../properties/countable.md).

## Proof

Every subset of a nowhere dense set is nowhere dense and hence
closed. This makes each nowhere dense set closed and discrete,
so countable extent makes it countable. A meagre subset lies in
a countable union of such sets and is therefore countable.
Apply this to the whole space. $\blacksquare$
