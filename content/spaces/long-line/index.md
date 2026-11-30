---
name: Long line
aliases: [two-sided long line]
cross_ids:
  pi-base: S000149
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LongLine
  module: TopologyByExample.Spaces.LongLine
forms:
  subject: the long line
---
## Definition

Let $L = \omega_1 \times [0, 1)$ be the [long ray](../long-ray/index.md), with the lexicographic order
$(\alpha, s) < (\beta, t)$ iff $\alpha < \beta$, or $\alpha = \beta$ and $s < t$, and least point
$0 = (0, 0)$, and let $M = L \setminus \{0\}$ be the [open long ray](../open-long-ray/index.md). Take a
second copy of $M$, whose points are written $-p$ for $p \in M$, ordered in reverse: $-p < -q$ iff
$q < p$. The long line $\Lambda$ is the set $(-M) \cup L$, ordered by these two orders and by putting
every point $-p$ below every point of $L$; it carries the order topology.

So $\Lambda$ is two copies of the long ray, one of them reversed, joined at the common point $0$: the
points $-p$ approach $0$ from below as $p$ approaches $0$ in $M$. The order of $\Lambda$ has no
greatest element, since each point $(\alpha, t)$ of $L$ lies below $(\alpha + 1, 0)$ and each point
$-p$ below $0$, and for the same reason $M$ has no greatest element, so $-M$, and with it $\Lambda$,
has no least element. For $x \le y$ in $\Lambda$ write $[x, y] = \{z : x \le z \le y\}$.

## Description

The long line is [linearly orderable](linearly-orderable.md), and
[every nonempty set with an upper bound has a least upper bound](results/conditionally-complete.md).
Every closed interval $[x, y]$ with $x < y$ is
[homeomorphic to $[0, 1]$](results/closed-intervals-arcs.md). The long line is
[path connected](path-connected.md), [first countable](first-countable.md) and
[weakly locally compact](weakly-locally-compact.md), and, since
[countable sets are bounded on both sides](results/countable-sets-bounded.md), it is
[sequentially compact](sequentially-compact.md) but [not compact](compact.md). Like the long ray, it is
[not paracompact](../../theorems/paracompact-countably-compact-implies-compact.md) and
[not metrizable](../../theorems/metrizable-sequentially-compact-implies-compact.md).

The points above $0$ form [an open subspace homeomorphic to the open long ray](results/open-long-ray-open.md),
so the long line [does not satisfy the countable chain condition](countable-chain-condition.md) and is
[not perfectly normal](perfectly-normal.md); it is
[completely normal](../../theorems/linearly-orderable-implies-completely-normal.md). In these
respects it agrees with the long ray, but it is not homeomorphic to it. Since $\Lambda$ has neither a
least nor a greatest point, removing any point $z$ from $\Lambda$ leaves the union of the disjoint
nonempty open sets $\{x : x < z\}$ and $\{x : x > z\}$, which is not connected and so
[not path connected](../../theorems/path-connected-implies-connected.md), while removing $0$ from the
long ray leaves the open long ray, which is [path connected](../open-long-ray/path-connected.md). It
is not homeomorphic to the open long ray either: that is
[not countably compact](../open-long-ray/countably-compact.md), whereas $\Lambda$ is, since
[sequentially compact spaces are countably compact](../../theorems/sequentially-compact-implies-countably-compact.md).
