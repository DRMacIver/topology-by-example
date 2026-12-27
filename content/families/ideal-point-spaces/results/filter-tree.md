---
name: 'Testing a filter tree at its first level'
order: 14
status: lean
lean: TopologyByExample.IdealPoint.System.pytkeev_tree
---
## Statement

The tree of the dual filter of $\mathcal I$ has the Pytkeev
property exactly when $Z(\mathcal I)$ does. The tree topology is
the one used for the [tree of the summable ideal](../../../spaces/summable-filter-tree/index.md).

## Proof

*From the tree to its first level.* The subspace consisting of the root and its immediate successors
is a copy of $Z(\mathcal I)$. An open neighbourhood at the root
contains all but a small set of successor cones. Conversely, the
root together with any such collection of cones is open. The
Pytkeev property passes to subspaces.

*From the first level to the tree.* Let a node $s$ belong to the closure
of a set $A$ omitting $s$. The labels of successor cones meeting
$A$ form a positive set. Choose a point of $A$ in each such cone.
Apply the [refinement test](pytkeev.md) to the labels and replace
each label by its chosen point. The resulting sets are infinite
since distinct successor cones are disjoint. Every neighbourhood
of $s$ contains one of these sets. $\blacksquare$
