---
name: Branching line with right-hand gaps
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ScheduledLine.Space
  module: TopologyByExample.Spaces.RealAndMetric.Bundle13
forms:
  subject: the branching line with right-hand gaps
---
## Definition

Call a function $F:\mathbb R\to\mathbb R$ a *schedule* if for each
$t$ there is $v>t$ such that $F$ vanishes on $(t,v)$. Write
$F_{\le t}$ for the function agreeing with $F$ through time $t$
and zero thereafter. The points of $X$ are pairs $(t,H)$ with $t$
real and $H$ a schedule vanishing after $t$.

For every schedule $F$ define a branch
$$
b_F(t)=(t,F_{\le t}).
$$
A set $U$ is open if $b_F^{-1}(U)$ is open in $\mathbb R$ for every
schedule $F$. This defines a topology since preimages preserve
unions and intersections.

## Description

This [$T_1$](t1.md) space is [locally $1$-Euclidean](locally-one-euclidean.md).
It has [no countable cover by Hausdorff subspaces](results/no-hausdorff-cover.md),
so it fails to be [countable-dimensional](countable-dimensional.md).
