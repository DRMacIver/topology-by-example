---
name: Nodec
aliases: [nowhere dense sets are closed]
role: secondary
counted: false
lean: (TopologyByExample.NodecSpace X)
lean_invariant: TopologyByExample.NodecSpace.invariant
forms:
  adjective: nodec
  predicate: is nodec
  negation: is not nodec
  plural: are nodec
  plural_negation: are not nodec
---
## Definition

A set is *nowhere dense* if its closure has empty interior.
A space is **nodec** if every nowhere dense subset is closed.

Equivalently, [every nowhere dense subset is discrete](../theorems/nodec-iff-nowhere-dense-discrete.md)
in its subspace topology.

## Motivation

Every [submaximal space](../theorems/submaximal-implies-nodec.md) is nodec.
When the isolated points are dense,
[the converse holds](../theorems/nodec-dense-isolated-points-imply-submaximal.md)
as well. The condition [passes to every subspace](../theorems/subspace-nodec.md).
