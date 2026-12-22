---
name: Uniform tube dispersion over binary marked branches and the double arrow square
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UniformDispersion.MarkedDoubleArrowSq
  module: TopologyByExample.Spaces.UniformDispersion
forms:
  subject: the uniform tube dispersion over binary marked branches and the double arrow square
---
## Definition

Let $B$ be the product of the [binary marked branches](../binary-marked-branches/index.md) with the [double arrow square](../double-arrow-square/index.md), let $S$ be the [rationally tilted sheets](../rationally-tilted-sheets/index.md) with dispersion point $p$, and put $P = S \setminus \{p\}$. The **uniform tube dispersion over binary marked branches and the double arrow square** is the space
$$X = \{\infty\} \cup (B \times P)$$
in which $B \times P$ is open with its product topology, and a set $U$ containing $\infty$ is open precisely when $U \cap (B \times P)$ is open and there is an open neighbourhood $V$ of $p$ in $S$ such that $\{\infty\} \cup (B \times (V \cap P)) \subseteq U$.

## Description

Because $B$ is $\sigma$-compact, first-countable, totally disconnected, and satisfies the countable chain condition, $X$ is [Hausdorff](t2.md), [regular](regular.md), [Lindelöf](lindelof.md), [first-countable](first-countable.md), satisfies the [countable chain condition](countable-chain-condition.md), has [cardinality $\mathfrak{c}$](cardinality-c.md), and has $\infty$ as a [dispersion point](has-dispersion-point.md). It inherits [non-separability](separable.md) from the binary marked branches, [failure of complete normality](completely-normal.md) from the double arrow square, and both [first category](second-category.md) and [non-$\sigma$-compactness](sigma-compact.md) from $S$.
