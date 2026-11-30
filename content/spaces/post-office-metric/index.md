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
  module: TopologyByExample.Spaces.PostOfficeMetric
forms:
  subject: the post office metric space
---
## Definition

Let $X = \mathbb{R}^2$ be the plane, with origin $0$ and Euclidean norm $\|\cdot\|$. The **post
office metric** on $X$ is
$$d(x, y) = \begin{cases} 0 & \text{if } x = y, \\ \|x\| + \|y\| & \text{if } x \ne y, \end{cases}$$
so that the distance between two different points is the length of the route from one to the
origin and on to the other. It is a metric: if $x \ne z$ then
$d(x, z) = \|x\| + \|z\| \le d(x, y) + d(y, z)$ for every $y$, since $d(x, y) \ge \|x\|$ when
$y \ne x$ and $d(y, z) \ge \|z\|$ when $y \ne z$.

The ball of radius $r \le \|x\|$ about a point $x \ne 0$ is $\{x\}$, and the ball of radius $r$
about the origin is the Euclidean disc of radius $r$. So every point other than the origin is
isolated, and the neighbourhoods of the origin are the sets containing a Euclidean disc about it.

## Description

The post office metric space is [metrizable](metrizable.md), and
[every point except the origin is isolated](almost-discrete.md).
[Every ball is closed as well as open](zero-dimensional.md), so the space is zero-dimensional. A
vertical line not through the origin is
[a closed discrete set with as many points as the real line](closed-discrete-continuum.md), and
[the origin has no compact neighbourhood](weakly-locally-compact.md).
