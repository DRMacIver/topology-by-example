---
name: Long ray
aliases: []
cross_ids:
  steen-seebach: [45]
  pi-base: S000038
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LongRay
  module: TopologyByExample.Spaces.LongRay
references:
  - {source: steen-seebach-2e, locator: "Example 45", note: "as the long line"}
  - {source: engelking, locator: "Problem 3.12.19, p. 237", note: "as the long line"}
forms:
  subject: the long ray
---
## Definition

Let $\omega_1$ be the [first uncountable ordinal](../omega-one/index.md), the set of countable
ordinals. The long ray $L$ is the set $\omega_1 \times [0, 1)$ with the lexicographic order:
$(\alpha, s) < (\beta, t)$ iff $\alpha < \beta$, or $\alpha = \beta$ and $s < t$. It carries the order
topology, with subbase the open rays $\{p : p < q\}$ and $\{p : p > q\}$ for $q \in L$.

So $L$ is a copy of $[0, 1)$ for each countable ordinal, laid end to end: the segment
$\{\alpha\} \times [0, 1)$ is followed by the point $(\alpha + 1, 0)$, and above each countable
limit ordinal $\lambda$ the point $(\lambda, 0)$ is the least upper bound of the points below it. The
least point $(0, 0)$ is written $0$. For $p \le q$ in $L$ write $[p, q] = \{x : p \le x \le q\}$.

## Description

The long ray is [linearly orderable](linearly-orderable.md) and its order has no gaps:
[every nonempty set with an upper bound has a least upper bound](results/conditionally-complete.md).
Every closed interval $[p, q]$ with $p < q$ is
[homeomorphic to $[0, 1]$](results/closed-intervals-arcs.md), so the long ray is a chain of
uncountably many arcs laid end to end. It is [path connected](path-connected.md),
[first countable](first-countable.md) and [weakly locally compact](weakly-locally-compact.md).

It is too long to be compact or separable. [Every countable set is bounded above](results/countable-sets-bounded.md),
so every sequence lies in a compact interval $[0, q]$, and the long ray is
[sequentially compact](sequentially-compact.md); but it is [not compact](compact.md), having no
greatest point. It is [not paracompact](../../theorems/paracompact-countably-compact-implies-compact.md)
and [not metrizable](../../theorems/metrizable-sequentially-compact-implies-compact.md). The open
intervals $((\alpha, \tfrac14), (\alpha, \tfrac12))$, $\alpha \in \omega_1$, are uncountably many
pairwise disjoint nonempty open sets, so it
[does not satisfy the countable chain condition](countable-chain-condition.md) and, since
[separable spaces satisfy it](../../theorems/separable-implies-countable-chain-condition.md), is not
separable. It is
[completely normal](../../theorems/linearly-orderable-implies-completely-normal.md) but
[not perfectly normal](perfectly-normal.md), since it contains
[a copy of $\omega_1$](results/omega-one-embeds.md).

The [open long ray](../open-long-ray/index.md) is $L \setminus \{0\}$, and the
[long line](../long-line/index.md) is two long rays joined at their least points. Neither is
homeomorphic to $L$. The open long ray is [not countably compact](../open-long-ray/countably-compact.md),
whereas $L$ is, since [sequentially compact spaces are countably compact](../../theorems/sequentially-compact-implies-countably-compact.md).
The long line has neither a least nor a greatest point, so removing any point $p$ from it leaves the
union of the disjoint nonempty open sets $\{x : x < p\}$ and $\{x : x > p\}$, which is not connected
and so [not path connected](../../theorems/path-connected-implies-connected.md). Removing $0$ from $L$
leaves the open long ray, which is [path connected](../open-long-ray/path-connected.md).
The [closed long ray](../closed-long-ray/index.md) is the one-point compactification of $L$.
