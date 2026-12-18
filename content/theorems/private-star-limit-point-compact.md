---
name: Limit point compactness of private stars
kind: transfer
operator: private-star
rule: iff-all
property: limit-point-compact
status: lean
lean: TopologyByExample.PrivateStar.limitPointCompact_iff
---
## Statement

The [private star](../operators/private-star.md) is limit point compact
if and only if $X$ is limit point compact.

## Proof

Suppose $X$ is limit point compact. A set containing a leaf over
$x$ has $x$ as an accumulation point. An infinite set containing
no leaf still has infinitely many points in $X$ after removing $r$,
so has an accumulation point there. Conversely, an infinite subset
of the closed copy of $X$ can accumulate only in $X$. $\blacksquare$
