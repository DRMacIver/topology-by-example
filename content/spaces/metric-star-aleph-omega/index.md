---
name: 'Metric star with $\aleph_\omega$ points on each level'
aliases: []
construction: base
lean:
  type: "TopologyByExample.MetricStar TopologyByExample.DiscreteAlephOmega.Space"
  module: TopologyByExample.Spaces.MetricStarCardinals
forms:
  subject: 'the metric star with $\aleph_\omega$ points on each level'
---
## Definition

Let $D$ be a set of cardinality $\aleph_\omega$. The space consists of a point $v$, the *vertex*, and the points $(d, n)$ with $d \in D$ and $n \in \mathbb N$. Put
$h(v) = 0$ and $h(d, n) = 1/(n + 1)$. The topology is given by the metric with distance $h(x) + h(y)$ between two different points $x$ and $y$. The triangle
inequality holds because $h$ is not negative, and the distance between different points is positive because $v$ is the only point with
$h(v) = 0$.

## Description

A point $(d, n)$ is isolated, since every other point has distance at least $1/(n + 1)$ from it. Every neighbourhood of $v$ contains the
points $(d, n)$ for all $d \in D$ and all large $n$. So [$v$ is the only point that is not isolated](almost-discrete.md), and
[$v$ has no countable neighbourhood](locally-countable.md). The space is [metrizable](metrizable.md) and has cardinality $\aleph_\omega$, because $\aleph_0 \cdot \kappa + 1 = \kappa$ for every infinite cardinal $\kappa$.
