---
name: Closed points in singleton closures in a $T_{1/2}$ space
kind: general
concerns: {properties: [t-half, has-closed-point]}
status: lean
lean: TopologyByExample.THalfSpace.closedPoint
---
## Statement

In a [$T_{1/2}$ space](../properties/t-half.md) every singleton closure
contains a [closed point](../properties/has-closed-point.md).

## Proof

If $\{x\}$ is closed, take $x$ itself. Otherwise choose
$y\in\overline{\{x\}}\setminus\{x\}$. Every open neighbourhood of
$y$ contains $x$, so $\{y\}$ cannot be open. It must therefore be
closed. $\blacksquare$
