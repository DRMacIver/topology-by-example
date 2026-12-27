---
name: 'The almost P condition at infinity'
kind: general
concerns:
  properties: [almost-p-space, compact, gdelta-points]
status: lean
lean: TopologyByExample.AlmostPSpace.onePoint_iff
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
of $X$ is an [almost P-space](../properties/almost-p-space.md) if and
only if $X$ is an almost P-space and $\{\infty\}$ is open whenever
it is a $G_\delta$ set.

## Proof

The original space is open in the compactification, so
[inherits the almost P property](open-subspace-almost-p-space.md).
A $G_\delta$ singleton at infinity must have nonempty interior,
hence be open. The singleton at infinity is open exactly when $X$ is compact.

Conversely, any nonempty $G_\delta$ set meeting $X$ contains a
nonempty relatively open set there, which is open in the
compactification as well. The only nonempty subset missing $X$
is $\{\infty\}$, covered by the second condition. $\blacksquare$
