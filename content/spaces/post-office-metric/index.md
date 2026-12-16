---
name: "Post office metric"
aliases: []
cross_ids:
  steen-seebach: [139]
  pi-base: S000133
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PostOfficeMetric"
  module: TopologyByExample.Spaces.RealAndMetric.Bundle05
forms:
  subject: the post office metric space
---
## Definition

Let $X = \mathbb{R}^2$ be the plane, with origin $0$ and Euclidean norm $\|\cdot\|$. The **post
office metric** on $X$ is
$$d(x, y) = \begin{cases} 0 & \text{if } x = y, \\ \|x\| + \|y\| & \text{if } x \ne y, \end{cases}$$
so that the distance between two different points is the length of the route from one to the
origin and on to the other. It is a metric. It is symmetric, and $d(x, y) > 0$ for $x \ne y$,
since two different points are not both the origin. For the triangle inequality, let $x, y, z$ be
points. If $x = z$, then $d(x, z) = 0$. If $x \ne z$ and $y = x$ or $y = z$, then
$d(x, z) = d(x, y) + d(y, z)$. Otherwise $d(x, y) \ge \|x\|$ and $d(y, z) \ge \|z\|$, so
$d(x, z) = \|x\| + \|z\| \le d(x, y) + d(y, z)$.

The ball of radius $r$, $0 < r \le \|x\|$, about a point $x \ne 0$ is $\{x\}$, and the ball of radius $r$
about the origin is the Euclidean disc of radius $r$. So every point other than the origin is
isolated, and the neighbourhoods of the origin are the sets containing a Euclidean disc about it.

## Description

The post office metric space is [metrizable](metrizable.md), and
[every point except the origin is isolated](almost-discrete.md).
[Every ball is closed as well as open](zero-dimensional.md), so the space is zero-dimensional. The
vertical line through $(1, 0)$ is
[a closed discrete set with as many points as the real line](closed-discrete-continuum.md), and
[the origin has no compact neighbourhood](weakly-locally-compact.md).
