---
name: Symmetrizability of a pointed word tree
kind: general
concerns:
  properties: [symmetrizable, t1]
  spaces: [tree-of-pointed-lines]
status: lean
lean: TopologyByExample.PointedWordTree.symmetrizable_iff
---
## Statement

For every pointed space $(X,o)$ the [word tree](../spaces/tree-of-pointed-lines/index.md)
$T(X,o)$ is symmetrizable if and only if $X$ is symmetrizable.

## Proof

*From the tree to $X$.* [Symmetrizability implies $T_1$](symmetrizable-implies-t1.md), so
the [embedded root branch](pointed-word-tree-branches.md) shows
that $X$ is $T_1$. This branch is closed since it consists of
the padded words whose coordinate at position one equals $o$.
Symmetrizability passes to closed subspaces. Indeed, restrict the
symmetric distance, testing openness by adjoining the complement
of the closed subspace.

*From $X$ to the tree.* Each branch is an embedded copy of $X$.
A word lies in its own branch and, if nonempty, in just one other
branch. Apply [symmetrizability for point-finite covers](symmetrizable-point-finite-cover.md),
since the branches test openness. $\blacksquare$
