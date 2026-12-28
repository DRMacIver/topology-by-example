---
name: 'The $\Delta$ property of a retract with isolated complement'
kind: general
concerns: {properties: [delta-set-space]}
status: lean
lean: TopologyByExample.DeltaSetSpace.iff_isolated_retract
---
## Statement

Let $X$ be a retract of $Y$ such that each point of $Y\setminus X$
is isolated. Then $Y$ is a [$\Delta$-space](../properties/delta-set-space.md)
if and only if $X$ is.

## Proof

The property [passes to subspaces](delta-set-space-continuous-injections.md).
Conversely, suppose $X$ is a $\Delta$-space and let $p\colon Y\to X$
be a retraction. Given $u\colon Y\to\mathbb N$, take a
[majorant](delta-set-space-majorants.md) $g$ of $u|_X$ with closed
sublevel sets. Set
$$
v(y)=\max\{g(p(y)),u(y)\}.
$$
Then $\{v>n\}$ is the union of the open set $p^{-1}(\{g>n\})$
and some isolated points outside $X$. So $v$ majorises $u$ and has
closed sublevel sets, as required. $\blacksquare$
