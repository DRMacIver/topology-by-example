---
name: The same sets converge to the root
order: 1
status: lean
lean: TopologyByExample.Alpha.TransversalStars.Coarse.converges_iff
---
## Statement

A set of words converges to the root in the coarser topology if
and only if it converges to the root in the
[original topology](../../star-branch-space/index.md).

## Proof

*Original convergence gives convergence in the coarser topology.*
Each test meets every star and branch at most once, so each
neighbourhood of the root in the coarser topology is a neighbourhood
in the original topology.

*Convergence in the coarser topology gives original convergence.*
Suppose $A$ does not converge to the root in the original topology.
By the [convergence criterion](../../star-branch-space/results/convergence.md)
there is no finite cover of its nonempty words by stars and branches.
Thus $A$ contains an [infinite set of nonempty words](../../star-branch-space/results/thin-sets.md)
meeting each star and each branch only finitely.

Apply the [infinite Ramsey theorem for pairs](../../../theorems/infinite-homogeneous-pairs.md)
to comparability by initial segments on this infinite set. An infinite
set of pairwise comparable words lies on one branch, so we obtain
infinitely many pairwise incomparable words. Apply the theorem again
to equality of parents. Infinitely many words with the same parent
would lie in a single star. The remaining alternative gives infinitely
many incomparable words with distinct parents. These form a test
contained in $A$, so its complement disproves convergence of $A$
in the coarser topology. $\blacksquare$
