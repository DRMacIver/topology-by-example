---
name: 'A discrete set in a separable subspace'
order: 19
status: lean
lean: TopologyByExample.IsolatedTwins.lower_markers
---
## Statement

In either construction with $A$ contained in the reserve, some
separable subspace of $K$ contains a discrete set of cardinality
$\mathfrak c$.

## Proof

Take the list $E$ and centres from the
[missing limits argument](boundary.md). Use the lower point of
each centre as a marker. All children of these markers lie in
$E$. This remains true after [moving children](moving.md) since
each member of $E$ is a lower point.

Each marker is in the closure of $E$. Its patch contains only
that marker and members of $E$, by the
[recursive formula](../../paired-cantor-patches/results/patches.md)
and the singleton patches of the reserved points. Thus the
markers are discrete and their union with $E$ is separable. $\blacksquare$
