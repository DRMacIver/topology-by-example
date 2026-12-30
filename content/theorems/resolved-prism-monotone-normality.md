---
name: 'When is a resolved prism monotonically normal?'
kind: general
concerns:
  properties: [monotonically-normal, separable, metrizable]
status: lean
lean: TopologyByExample.LuzinResolution.monotoneNormal_iff
---
## Statement

For any $E\subseteq[-1,1]$, the [resolved prism](resolved-prism.md)
is [monotonically normal](../properties/monotonically-normal.md)
if and only if $E$ is countable.

## Proof

For countable $E$ the space embeds in a countable product of real
lines and so is metrizable. In a compatible metric, choose at
each point of an open set a ball contained in it and halve the
radius. When two resulting balls meet, the centre of the one
with smaller radius belongs to the original larger ball. This
gives a monotone normality operator.

Conversely, the positive-height part $v>0$ is
[second countable](resolved-prism-countable-coordinates.md).
It is dense. From any point one can increase the height slightly
while keeping $t$ fixed. Starting at height zero, take
$u=vz_x(p)$ if $p\in F_x$, and $u=0$ at an ordinary point.
The lifted points converge to $p$ by the
[neighbourhood description](resolved-prism.md).

Thus the space and its cube are separable. In particular the cube
has the countable chain condition. The
[projection is fully closed](resolved-prism-fully-closed.md), so
under monotone normality [only countably many fibres can contain
three points](monotone-normal-fully-closed.md). Every $x\in E$
gives such a fibre. $\blacksquare$
