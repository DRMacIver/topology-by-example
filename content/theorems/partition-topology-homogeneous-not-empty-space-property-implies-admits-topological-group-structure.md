---
name: 'A compatible group on a homogeneous partition space'
kind: implication
hypotheses: [partition-topology, homogeneous, ~empty-space-property]
conclusion: admits-topological-group-structure
status: lean
lean: TopologyByExample.group_of_partition
cross_ids:
  pi-base: [T000470]
---
## Statement

Every nonempty homogeneous partition space admits a topological group structure.

## Proof

Fix a block of the partition. Homeomorphisms preserve the blocks,
which are the classes of topologically indistinguishable points.
By homogeneity, each block can be carried onto the chosen one.
Choosing such a bijection for each block identifies the space with
the product of the discrete set of blocks and the chosen block with
its indiscrete topology. This is a homeomorphism since the open sets
on either side are precisely the unions of whole blocks.

Give each factor a group structure. For a finite nonempty set one
can use a cyclic group, and for an infinite set the group of finite
subsets under symmetric difference has the required cardinality.
The operations are continuous on each factor, hence also on the product.
$\blacksquare$
