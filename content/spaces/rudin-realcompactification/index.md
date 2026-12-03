---
name: Rudin’s realcompactification
aliases: []
cross_ids:
  pi-base: S000208
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.RudinRealcompactification.Space
  module: TopologyByExample.Spaces.RudinRealcompactStatements
forms:
  subject: Rudin’s realcompactification
references:
- source: rudin-1971-dowker
  locator: §IV.4, pp. 184–186
---
## Definition

Let $\omega_n$ be the initial ordinal of cardinality $\aleph_n$. The *cofinality* $\operatorname{cf}(\alpha)$ of an ordinal $\alpha$ is the least cardinality of a cofinal subset of $\alpha$. Let $Y$ be the set of all functions $x$ on the positive integers $\{1, 2, \dots\}$ satisfying
$$
x(n) \le \omega_n \quad (n \ge 1), \qquad
\operatorname{cf}(x(n)) > \aleph_0 \quad (n \ge 1).
$$
In particular, every coordinate $x(n)$ is a limit ordinal with $x(n) \ge \omega_1$.

Write $0$ for the constant zero function on $\{1, 2, \dots\}$. For functions $a$ and $b$ on $\{1, 2, \dots\}$ with $a(n) \le \omega_n$ and $b(n) \le \omega_n$ for every $n \ge 1$, define the basic half-open box
$$
(a, b] = \{x \in Y : a(n) < x(n) \le b(n) \text{ for every } n \ge 1\}.
$$
These boxes form a base for the topology on $Y$: taking $a = 0$ and $b(n) = \omega_n$ gives all of $Y$, and the intersection of two boxes has coordinatewise maximum lower bound and coordinatewise minimum upper bound. Every open neighbourhood of $x \in Y$ contains a box of the form $(a, x]$ with $a(n) < x(n)$ for every $n \ge 1$. Moreover, every basic box $(a, b]$ is clopen: if $x \notin (a, b]$, then for some $n \ge 1$ either $x(n) \le a(n)$ (so $(0, x]$ misses $(a, b]$) or $x(n) > b(n)$ (so $(c, x]$ misses $(a, b]$, where $c(n) = b(n)$ and $c(k) = 0$ for $k \ne n$).

Thus $Y$ contains [Rudin’s Dowker space](../rudin-dowker-space/index.md) $X$, which consists of the points of $Y$ whose coordinate cofinalities are strictly bounded by some finite aleph $\aleph_i$ (with $i < \omega$ allowed to depend on the point).

## Description

The natural inclusion of Rudin’s Dowker space $X$ into $Y$ is a [dense embedding](results/dense-inclusion.md). Every continuous real-valued function on $X$ has a [unique continuous extension](results/real-functions-extend.md) to $Y$. The space $Y$ is [realcompact](realcompact.md), and these facts identify it with the [Hewitt realcompactification](results/hewitt-identification.md) of $X$.

Every open cover of $Y$ has a [refinement which is an open partition](results/open-partition-refinement.md), so $Y$ is [paracompact](paracompact.md). It is [Hausdorff](t2.md) and a [P-space](p-space.md), but [not Lindelöf](lindelof.md). Its least point is [isolated](has-isolated-point.md), yet the space is [not scattered](scattered.md). It is [not completely normal](completely-normal.md), [not extremally disconnected](extremally-disconnected.md), and [fails the countable chain condition](countable-chain-condition.md).

The point $t(n) = \omega_n$ lies in $Y$ and [does not belong to $X$](results/proper-extension.md). Nevertheless, both spaces have [cardinality](results/cardinality.md) $\aleph_\omega^{\aleph_0}$.
