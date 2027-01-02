---
name: Compact subsets
order: 4
status: lean
lean: TopologyByExample.Alpha.TransversalStars.compact_iff
---
## Statement

A set $K\subseteq T$ is compact if and only if it is finite or
contains the root and is covered, apart from the root, by finitely
many stars and branches.

## Proof

*The stated sets are compact.* Finite sets are compact. In the other
case a member of an open cover containing the root covers all but
finitely many points of $K$ by the
[convergence criterion](convergence.md).

*Every compact set has this form.* Let $K$ be compact. If it misses
the root, it is discrete and therefore finite. Otherwise for every
open neighbourhood $U$ of the root the set $K\setminus U$ is compact
and discrete, hence finite. Thus $K$ converges to the root and the
[convergence criterion](convergence.md) gives the required cover.
$\blacksquare$
