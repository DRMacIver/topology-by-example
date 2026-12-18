---
name: "An $S_3$-decorated suspension is acyclic iff the space is"
kind: transfer
operator: s3-decorated-suspension
rule: iff-all
property: acyclic
status: lean
lean: TopologyByExample.DecoratedSuspension.acyclicSpace_iff
---
## Statement

The $S_3$-decorated suspension [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) $S_{S_3}(X)$ is [acyclic](../properties/acyclic.md) if and only if $X$ is acyclic.

## Proof

Because $S_{S_3}(X)$ is homotopy equivalent to the
[two-pole extension](../operators/two-pole-extension.md) $S(X)$, $S_{S_3}(X)$ is acyclic if
and only if $S(X)$ is acyclic, which holds if and only if $X$ is
[acyclic](two-pole-extension-acyclic.md). $\blacksquare$
