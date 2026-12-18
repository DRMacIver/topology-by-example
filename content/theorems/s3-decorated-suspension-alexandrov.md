---
name: "An $S_3$-decorated suspension is Alexandrov iff the space is"
kind: transfer
operator: s3-decorated-suspension
rule: iff-all
property: alexandrov
status: lean
lean: TopologyByExample.OrdinalSumLeft.alexandrovDiscrete_iff
---
## Statement

The $S_3$-decorated suspension [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) $S_{S_3}(X)$ is [Alexandrov](../properties/alexandrov.md) if and only if $X$ is
Alexandrov.

## Proof

*If $X$ is Alexandrov.* An arbitrary intersection of open sets of $S_{S_3}(X)$ meets $X$ in an
open set of $X$, meets the adjoined poset in an upper set (as an intersection of upper
sets), and contains all of $X$ whenever it contains an adjoined point (since every member
does).

*If $S_{S_3}(X)$ is Alexandrov.* Because $X$ is an open subspace of $S_{S_3}(X)$, any intersection
of open sets of $X$ is open in $S_{S_3}(X)$ and hence in $X$. $\blacksquare$
