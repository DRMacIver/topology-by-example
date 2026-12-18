---
name: "An $S_3$-decorated suspension is rationally acyclic iff the space is"
kind: transfer
operator: s3-decorated-suspension
rule: iff-all
property: rationally-acyclic
status: lean
lean: TopologyByExample.DecoratedSuspension.rationallyAcyclicSpace_iff
---
## Statement

The $S_3$-decorated suspension [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) $S_{S_3}(X)$ is [rationally acyclic](../properties/rationally-acyclic.md) if and
only if $X$ is rationally acyclic.

## Proof

Because $S_{S_3}(X)$ is homotopy equivalent to the
[two-pole extension](../operators/two-pole-extension.md) $S(X)$, $S_{S_3}(X)$ is rationally
acyclic if and only if $S(X)$ is rationally acyclic, which holds if and only if $X$ is
[rationally acyclic](two-pole-extension-rationally-acyclic.md). $\blacksquare$
