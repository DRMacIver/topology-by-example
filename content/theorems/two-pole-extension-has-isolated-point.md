---
name: The two-pole extension of a nonempty space has an isolated point iff the space does
kind: transfer
operator: two-pole-extension
rule: iff-all
property: has-isolated-point
conditions: [arg1.nonempty]
forward_lean: TopologyByExample.TwoPoleExtension.hasIsolatedPoint_of
status: lean
lean: TopologyByExample.TwoPoleExtension.hasIsolatedPoint_iff
---
## Statement

If $X$ has an [isolated point](../properties/has-isolated-point.md), then so does its
[two-pole extension](../operators/two-pole-extension.md) $S(X)$. Conversely, if $X$ is
nonempty and $S(X)$ has an isolated point, then $X$ has an isolated point.

## Proof

*If $X$ has an isolated point.* If $\{x\}$ is open in $X$, then $\{x\}$ is open in $S(X)$
because [$X$ is an open subspace of $S(X)$](two-pole-extension-open-embedding.md).

*If $X$ is nonempty and $S(X)$ has an isolated point.* Every open set containing a pole
contains all of $X$. Since $X$ is nonempty, neither pole singleton is open. Therefore any
isolated point of $S(X)$ lies in $X$, and its singleton is open in $X$. $\blacksquare$

The nonemptiness condition is needed for the converse: the empty space has no isolated
point, while its two-pole extension is the two-point discrete space.
