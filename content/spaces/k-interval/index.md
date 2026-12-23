---
name: K-topology on $[-2, 2]$
aliases: []
cross_ids: {}
construction: base
lean:
  type: TopologyByExample.KInterval
  module: TopologyByExample.Spaces.KInterval
forms:
  subject: the K-topology on $[-2, 2]$
---
## Definition

Let $K = \{1/n : n = 1, 2, 3, \dots\}$. The [K-topology](../k-topology/index.md) on $\mathbb{R}$ has as
its open sets the sets $U \setminus B$ with $U$ open in the Euclidean topology and $B \subseteq K$. The
space $I_K$ is the closed interval $[-2, 2]$ with the subspace topology of the K-topology.

At a point other than $0$, the K-topology and the Euclidean topology have the same neighbourhoods. A point
$x \notin K$ with $x \ne 0$ has a Euclidean neighbourhood that misses $K$, and $1/n$ has one that contains no
other point of $K$. The sets $(-\varepsilon, \varepsilon) \setminus K$ with $0 < \varepsilon \le 2$ form a
neighbourhood base at $0$ in $I_K$.

## Description

The space is [second countable](second-countable.md) and [submetrizable](submetrizable.md) but
[not regular](regular.md), since the closed set $K$ and the point $0$ have no disjoint neighbourhoods. A
real-valued function that is continuous on $I_K$ is also continuous for the Euclidean topology of $[-2, 2]$. So
the space is [pseudocompact](pseudocompact.md) and has the [fixed-point property](fixed-point-property.md),
like the usual closed interval.
