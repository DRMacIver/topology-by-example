---
name: No injective sequence converges in a tree of hyperconnected blocks
kind: general
concerns: {properties: [has-nontrivial-convergent-sequence, cut-point-space]}
status: lean
lean: TopologyByExample.BlockTrees.not_sequence
---
## Statement

A [tree of hyperconnected blocks](hyperconnected-block-tree.md)
has no [injective convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

Suppose an injective sequence converges. If infinitely many terms
lie in one star, the coordinate projection of that star takes those
terms to an injective convergent sequence in its block. This is
[impossible](../spaces/few-maps-limits/has-nontrivial-convergent-sequence.md).
Thus each star contains just finitely many terms. Remove the limit
from the range. The remaining set is closed, since its trace on each
star is finite and the blocks are
[$T_1$](../spaces/few-maps-limits/t1.md). Its complement is a
neighbourhood of the limit missing all but at most one term.
$\blacksquare$
