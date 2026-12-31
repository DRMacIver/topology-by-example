---
name: The closed long ray with an extra open point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.LongRayWithOpenTip.nontrivial, lean_proof: '@Nontrivial.to_nonempty _ TopologyByExample.LongRayWithOpenTip.nontrivial'}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LongRayWithOpenTip.nontrivial}
lean:
  type: TopologyByExample.LongRayWithOpenTip.Space
  module: TopologyByExample.Spaces.LongRayWithOpenTip
forms:
  subject: the closed long ray with an extra open point
---
## Definition

Let $L$ be the [closed long ray](../closed-long-ray/index.md)
with last point $\infty$. Adjoin a point $t$. A subset $U$ of
$X=L\cup\{t\}$ is open if $U\cap L$ is open in $L$ and
$\infty\in U$ implies $t\in U$.

Let $q\colon X\to L$ fix the points of $L$ and send $t$ to $\infty$. This
projection is continuous. For $U$ open in $L$, the set $q^{-1}(U)$ has
trace $U$ on $L$, and it contains $t$ if $\infty\in U$.

## Description

The extra point is [isolated](has-isolated-point.md), yet the
space is [connected](connected.md). Every continuous real function
takes the same value at $t$ as at $\infty$. Since each dense cozero
set on $L$ contains $\infty$, the space retains
[cozero complementation](cozero-complemented.md).
