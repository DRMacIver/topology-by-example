---
name: 'The $\Delta$ property of an open subspace with finite complement'
kind: general
concerns: {properties: [delta-set-space]}
status: lean
lean: TopologyByExample.DeltaSetSpace.iff_open_finite_complement
---
## Statement

Let $X$ be an open subspace of $Y$ with finite complement. Then
$Y$ is a [$\Delta$-space](../properties/delta-set-space.md) if and
only if $X$ is.

## Proof

The property [passes to subspaces](delta-set-space-continuous-injections.md).
Conversely, let $X$ be a $\Delta$-space. Given $u\colon Y\to\mathbb N$,
choose a bound $m$ for $u$ on $Y\setminus X$ and a
[majorant](delta-set-space-majorants.md) $g$ of $u|_X$ with closed
sublevel sets. Define $v$ to be $\max\{m,g\}$ on $X$ and $m$
elsewhere. Then $v\ge u$. For $n<m$ the set $\{v>n\}$ is $Y$,
and for $n\ge m$ it is $\{x\in X:g(x)>n\}$, open in $X$ and
hence in $Y$. $\blacksquare$
