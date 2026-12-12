---
name: Total separation and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: totally-separated
status: lean
lean: TopologyByExample.AlexandroffDuplicate.totallySeparatedSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[totally separated](../properties/totally-separated.md) if and only if $X$ is totally
separated.

## Proof

Clopen sets separating inner points restrict to clopen sets separating the
corresponding points of $X$. Conversely, clopen sets in $X$ pull back under $p$ to
clopen sets. These separate inner points if $X$ is totally separated, and an outer
singleton separates its point from every other point. $\blacksquare$
