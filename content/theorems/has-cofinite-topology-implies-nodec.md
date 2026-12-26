---
name: 'Cofinite spaces are nodec'
kind: implication
hypotheses: [has-cofinite-topology]
conclusion: nodec
status: lean
lean: TopologyByExample.NodecSpace.of_cofinite
---
## Statement

A space with the [cofinite topology](../properties/has-cofinite-topology.md)
is [nodec](../properties/nodec.md).

## Proof

In a nonempty space the closure of a nowhere dense set is proper.
A proper closed set in a cofinite topology is finite, and all its subsets
are therefore closed. In the empty space the conclusion holds immediately. $\blacksquare$
