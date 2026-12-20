---
name: Pinched long strip with an extra interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PinchedStrip.Space
  module: TopologyByExample.Spaces.PinchedStrip.Base
forms:
  subject: the pinched long strip with an extra interval
---
## Definition

Let $L$ be the [closed long ray](../closed-long-ray/index.md) with
endpoints $0$ and $\infty$, and put $I=[0,1]$. Identify $(0,0)$ with
$(\infty,0)$ in $L\times I$, leaving all other points distinct. Write
$q:L\times I\to K$ for the quotient map and $e(t)=q(\infty,t)$ for the
long edge.

Adjoin a disjoint copy $I^+=\{t^+:t\in I\}$ of the interval to $K$.
A subset of $X=K\cup I^+$ is open if its traces on both pieces are
open and it contains $t^+$ whenever it contains $e(t)$. These conditions
are preserved by arbitrary unions and finite intersections. The map
$p:X\to K$ fixing $K$ and sending $t^+$ to $e(t)$ is continuous.

## Description

The bottom edge is a [long circle](../long-circle/results/closed-long-ray-quotient.md).
The space retracts onto it and is
[weakly contractible](weakly-contractible.md) but
[not semilocally contractible](semilocally-contractible.md).
The extra interval gives [countable $\pi$-character](countable-pi-character.md)
even along the long edge. Using the positive heights of the strip gives
[cozero complementation](cozero-complemented.md).
