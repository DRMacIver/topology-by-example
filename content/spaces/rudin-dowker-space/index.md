---
name: Rudin’s Dowker space
aliases: []
cross_ids:
  pi-base: S000138
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.RudinDowker.Space
  module: TopologyByExample.Spaces.SetTheoretic.Bundle05
forms:
  subject: Rudin’s Dowker space
references:
- source: rudin-1971-dowker
  locator: §I, p. 179
---
## Definition

Let $\omega_n$ be the initial ordinal of cardinality $\aleph_n$, with $\omega_0 = \omega$.
The *cofinality* $\operatorname{cf}(\alpha)$ of an ordinal $\alpha$ is the least cardinality of a cofinal subset of $\alpha$ (for a limit ordinal, an unbounded subset of $\alpha$).
Rudin’s Dowker space $X$ consists of all functions $x$ on the positive integers $\{1, 2, \dots\}$ such that
$$
x(n) \le \omega_n \quad (n \ge 1), \qquad
\exists i < \omega\ \forall n \ge 1:\quad
\aleph_0 < \operatorname{cf}(x(n)) < \aleph_i.
$$
The finite bound $i$ may depend on $x$. In particular, every coordinate $x(n)$ is a limit ordinal with $x(n) \ge \omega_1$.

Write $0$ for the constant zero function on $\{1, 2, \dots\}$. For functions $a$ and $b$ on $\{1, 2, \dots\}$ satisfying $a(n) \le \omega_n$ and $b(n) \le \omega_n$ for every $n \ge 1$, define the basic half-open box
$$
(a, b] = \{x \in X : a(n) < x(n) \le b(n) \text{ for every } n \ge 1\}.
$$
These boxes form a base for the topology on $X$: taking $a = 0$ and $b(n) = \omega_n$ gives all of $X$, and the intersection of $(a, b]$ and $(a', b']$ is $(c, d]$ where $c(n) = \max(a(n), a'(n))$ and $d(n) = \min(b(n), b'(n))$. If $x \in (a, b]$, then $x \in (a, x] \subseteq (a, b]$, so every open neighbourhood of $x$ contains a box of the form $(a, x]$ with $a(n) < x(n)$ for every $n \ge 1$.

## Description

The space is [normal](normal.md) and [Hausdorff](t2.md), but [not countably paracompact](countably-paracompact.md), so its [product with the unit interval is not normal](results/interval-product.md). Every discrete family of subsets admits [pairwise disjoint open neighbourhoods](results/collectionwise-normality.md).

It is a [P-space](p-space.md), has an [isolated point](has-isolated-point.md), and is [not scattered](scattered.md). It is [not completely normal](completely-normal.md), [not extremally disconnected](extremally-disconnected.md), [not realcompact](realcompact.md), and fails the [countable chain condition](countable-chain-condition.md). Its [cardinality](results/cardinality.md) is $\aleph_\omega^{\aleph_0}$.
