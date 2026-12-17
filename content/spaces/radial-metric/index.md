---
name: "Radial metric"
aliases: [Paris metric, French railway metric]
cross_ids:
  steen-seebach: [140]
  pi-base: S000134
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.RadialMetric"
  module: TopologyByExample.Spaces.RadialMetric
forms:
  subject: the radial metric space
---
## Definition

Let $X = \mathbb{R}^2$ be the plane, with origin $0$ and Euclidean norm $\|\cdot\|$. Two points
$x, y$ are *radially aligned* if they lie on a common line through the origin (in particular,
every point is radially aligned with $0$). The **radial metric** on $X$ is
$$d(x, y) = \begin{cases} \|x - y\| & \text{if } x \text{ and } y \text{ are radially aligned}, \\
\|x\| + \|y\| & \text{otherwise,} \end{cases}$$
so that distances are measured along lines through the origin: to go between points on
different lines one travels in to the origin and out again.

It is a metric. It is symmetric, and always $\|x - y\| \le d(x, y) \le \|x\| + \|y\|$; in
particular $d(x, y) > 0$ for $x \ne y$. If $x, z$ are radially aligned,
$d(x, z) = \|x - z\| \le \|x - y\| + \|y - z\| \le d(x, y) + d(y, z)$. If not, then
$d(x, z) = \|x\| + \|z\|$, and there are three cases. If $y$ is radially aligned with neither of $x$
and $z$, then $d(x, y) + d(y, z) = \|x\| + 2\|y\| + \|z\| \ge d(x, z)$. If $y$ is radially aligned with $x$ but not
with $z$, then $d(y, z) = \|y\| + \|z\|$ and $d(x, y) \ge \|x\| - \|y\|$, so
$d(x, y) + d(y, z) \ge \|x\| + \|z\|$; exchanging the roles of $x$ and $z$ gives the case where $y$ is
radially aligned with $z$ but not with $x$. Finally, if $y$ is radially aligned with both, then
$y = 0$ (two points aligned with the same nonzero point lie on its line), and equality holds.

## Description

The radial metric is [complete](completely-metrizable.md), and
[the metric on each line through the origin is the Euclidean one](results/lines-euclidean.md).
Every sufficiently small open ball is injectively path connected, so the space is
[locally injectively path connected](locally-injectively-path-connected.md); it is also [path connected](path-connected.md). The vertical line through
$(1, 0)$ is [a closed discrete set with as many points as the real line](closed-discrete-continuum.md),
and [the origin has no compact neighbourhood](weakly-locally-compact.md).
