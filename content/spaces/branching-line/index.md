---
name: Branching line with finite switch sets
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BranchingLine.Space
  module: TopologyByExample.Spaces.RealAndMetric.Bundle13
forms:
  subject: the branching line with finite switch sets
---
## Definition

A point is a pair $(t,S)$ where $t\in\mathbb R$ and $S$ is a finite
subset of $(-\infty,t]$. Think of $t$ as the current time and $S$
as the times at which a switch has occurred.

For each finite set $F\subseteq\mathbb R$ define a branch
$$
b_F(t)=(t,F\cap(-\infty,t]).
$$
Declare a set $U$ open if $b_F^{-1}(U)$ is open in $\mathbb R$ for
every such $F$. This is a topology since inverse images preserve
unions and intersections.

## Description

Every branch is an [open copy of the real line](results/branches.md).
The space is [homogeneous](homogeneous.md) and has a
[cut point](has-cut-point.md). The time elapsed since the first
switch gives a [cozero set with no cozero complement](cozero-complemented.md).
