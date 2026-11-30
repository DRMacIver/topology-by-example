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

It is a metric. Always $\|x - y\| \le d(x, y) \le \|x\| + \|y\|$. If $x, z$ are radially aligned,
$d(x, z) = \|x - z\| \le \|x - y\| + \|y - z\| \le d(x, y) + d(y, z)$. If not, and $y$ is
radially aligned with neither of them, or with one of them only, the inequality
$d(x, z) = \|x\| + \|z\| \le d(x, y) + d(y, z)$ follows from $d(x, y) \ge \|x\| - \|y\|$ and the
like; and if $y$ is radially aligned with both, then $y = 0$ (two points aligned with the same
nonzero point lie on its line), where equality holds.

## Description

The radial metric is [complete](completely-metrizable.md), and
[the metric on each line through the origin is the Euclidean one](results/lines-euclidean.md).
[Every ball is path connected](locally-path-connected.md), so the space is
[path connected](path-connected.md) and locally path connected. The vertical line through
$(1, 0)$ is [a closed discrete set with as many points as the real line](closed-discrete-continuum.md),
and [the origin has no compact neighbourhood](weakly-locally-compact.md).
