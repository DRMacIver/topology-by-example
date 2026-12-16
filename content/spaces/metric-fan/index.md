---
name: "Metric fan"
aliases: ['metric fan with countably many spines']
cross_ids:
  pi-base: S000202
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.MetricFan"
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
forms:
  subject: the metric fan
---
## Definition

The metric fan is the subspace
$$X = \{v\} \cup \left\{ p_{m,n} : m, n \ge 1 \right\}, \qquad v = (0, 0), \quad p_{m,n} = \left( \frac{1}{m}, \frac{1}{mn} \right),$$
of the plane $\mathbb{R}^2$. The point $v$ is the *vertex*, and for each $m \ge 1$
the *$m$-th spine* is $S_m = \{p_{m,n} : n \ge 1\}$, a sequence of points on the
segment from $(1/m, 1/m)$ down to $(1/m, 0)$.

The points of $S_m$ converge in the plane to $(1/m, 0)$, which is not in $X$. A
ball of radius $\varepsilon$ about $v$ contains every spine $S_m$ with
$1/m < \varepsilon$, since every point of $S_m$ lies within $1/m$ of $v$ in each
coordinate. So the spines themselves approach the vertex, while each single spine
stays away from it.

## Description

The metric fan is a [metrizable](metrizable.md), [countable](countable.md) space in
which [every point but the vertex is isolated](almost-discrete.md), and
[a set containing the vertex is a neighbourhood of it exactly when it contains all but finitely many whole spines](results/open-sets.md). The vertex has
[no compact neighbourhood](weakly-locally-compact.md): every neighbourhood of it
contains a whole spine, whose points converge in the plane to a point outside the
fan. So the metric fan is a countable metrizable space that is not locally compact.

The [sequential fan](../sequential-fan/index.md) also consists of a vertex and countably many
spines of isolated points, and matching $p_{m,n}$ with its point $(m - 1, n - 1)$ matches the
spines of the two fans. But there a neighbourhood of the vertex must contain all but finitely
many points of every spine, instead of all but finitely many whole spines. The metric fan is
first countable, since
[metrizable spaces are first countable](../../theorems/metrizable-implies-first-countable.md),
while the sequential fan is [not first countable](../sequential-fan/first-countable.md).
[The compact subsets are the closed sets meeting each spine in a finite set](results/compact-sets.md),
so a compact set may meet every spine. The one-point compactification of the metric fan
is [homeomorphic to that of the sequential fan](../opc-sequential-fan/results/metric-fan.md), by
the matching of spines above, with the vertex of each fan sent to the point at infinity of the
other.
