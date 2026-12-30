---
name: A subset of a Lindelöf Σ-space is countable if all its countable subsets are closed in the space
kind: general
concerns: {properties: [lindelof-sigma, countable-sets-closed, countable]}
status: lean
lean: TopologyByExample.LindelofSigma.countable_of_closed_countable_parts
---
## Statement

Suppose $D$ is a subset of a
[Lindelöf Σ-space](../properties/lindelof-sigma.md) $X$ and
every countable subset of $D$ is closed in $X$. Then $D$ is
countable.

## Proof

Otherwise, by the [criterion on compact sets](lindelof-sigma-finite-compact-traces.md),
some compact set meets $D$ in an infinite set. Choose a countably
infinite subset of the intersection. It is closed, and remains
closed after any one of its points is removed. This gives an
infinite closed discrete subspace of a compact space, a contradiction. $\blacksquare$

The case $D=X$ is the countability of
[Lindelöf Σ-spaces with all countable sets closed](lindelof-sigma-countable-sets-closed.md).
