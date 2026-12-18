---
name: Zero-dimensional spaces have abelian fundamental groups
kind: implication
hypotheses: [zero-dimensional]
conclusion: abelian-fundamental-group
status: lean
lean: TopologyByExample.LocalHomotopy.abelian_of_zeroDimensional
---
## Statement

Every [zero-dimensional](../properties/zero-dimensional.md) space has
[abelian fundamental groups](../properties/abelian-fundamental-group.md).

## Proof

Take a loop $p$ based at $x$. Its inverse image of each clopen set is
empty or all of $[0,1]$ by connectedness. Since clopen sets form a base,
every value of $p$ belongs to exactly the same open sets as $x$.
The homotopy that equals $p$ at time zero and the constant loop at $x$
at every positive time is therefore continuous. Indeed, the inverse image
of every open set is empty or the whole square. This contracts $p$
fixing $x$, so the fundamental group is trivial and hence abelian. $\blacksquare$
