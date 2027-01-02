---
name: Convergence to the root
order: 2
status: lean
lean: TopologyByExample.Alpha.TransversalStars.converges_iff_paths
---
## Statement

A set $A\subseteq T$ converges to the root if and only if
$A\setminus\{\varnothing\}$ is covered by finitely many stars and
branches.

## Proof

*A finite cover gives convergence.* Each neighbourhood of the root
omits only finitely many words from each star and each branch, hence
only finitely many from a finite union of them.

*Convergence gives a finite cover.* If no such cover exists,
[choose an infinite subset](thin-sets.md) of $A$ missing the root
and meeting each star and branch only finitely. Its complement is
an open neighbourhood of the root omitting infinitely many points
of $A$. $\blacksquare$
