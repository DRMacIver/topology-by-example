---
name: "The $S_3$-decorated suspension of a nonempty space is hyperconnected iff the space is"
kind: transfer
operator: s3-decorated-suspension
rule: iff-all
property: hyperconnected
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OrdinalSumLeft.preirreducibleSpace_iff
---
## Statement

If $X$ is nonempty, then [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) $S_{S_3}(X)$ is
[hyperconnected](../properties/hyperconnected.md) if and only if $X$ is hyperconnected.

## Proof

*If $X$ is hyperconnected.* Since $X$ is nonempty and every open set containing an
adjoined point contains $X$, any two nonempty open sets of $S_{S_3}(X)$ have nonempty open
traces on $X$, which intersect.

*If $S_{S_3}(X)$ is hyperconnected.* This holds
[without the nonemptiness hypothesis](s3-decorated-suspension-hyperconnected-reflection.md). $\blacksquare$
