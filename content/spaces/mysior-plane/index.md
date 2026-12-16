---
name: Mysior plane
aliases: []
cross_ids:
  pi-base: S000215
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
lean:
  type: TopologyByExample.MysiorPlane
  module: TopologyByExample.Spaces.RealAndMetric.Bundle05
forms:
  subject: the Mysior plane
---
## Definition

The **Mysior plane** has underlying set $\mathbb{R}^2$. Call $\mathbb{R} \times \{0\}$ the *horizontal axis*. For each $x \in \mathbb{R}$ and $\varepsilon > 0$, define the basic set centred at $(x, 0)$ of radius $\varepsilon$ by
$$
U_\varepsilon(x) = \{(x, y) : |y| < \varepsilon\}
\cup \{(x + 1 + y, y) : 0 < y < \varepsilon\}
\cup \{(x + \sqrt{2} + y, -y) : 0 < y < \varepsilon\},
$$
consisting of a vertical segment through $(x, 0)$ and two slanted segments approaching $(x + 1, 0)$ from above and $(x + \sqrt{2}, 0)$ from below. A set $U \subseteq \mathbb{R}^2$ is open if for every $(x, 0) \in U$ there is $\varepsilon > 0$ with $U_\varepsilon(x) \subseteq U$.

These sets form a topology: the condition is preserved by arbitrary unions, and by finite intersections because $U_\delta(x) \subseteq U_\varepsilon(x)$ whenever $0 < \delta \le \varepsilon$. Every point off the horizontal axis is isolated. Moreover, $(x, 0)$ is the only point of the horizontal axis in $U_\varepsilon(x)$, so each $U_\varepsilon(x)$ is open, and the sets $U_\varepsilon(x)$ ($\varepsilon > 0$) form an open neighbourhood base at $(x, 0)$.

## Description

The space is [first countable](first-countable.md), [T₁](t1.md), [zero-dimensional](zero-dimensional.md) (and hence completely regular, since [zero-dimensional spaces are completely regular](../../theorems/zero-dimensional-implies-completely-regular.md)), [scattered](scattered.md) and [metacompact](metacompact.md), yet [not normal](normal.md) and [not countably paracompact](countably-paracompact.md). It is [not discrete](discrete.md), [not weakly locally compact](weakly-locally-compact.md) and [not pseudocompact](pseudocompact.md). The isolated points on the line $y = 1$ form an uncountable pairwise disjoint family of open singletons, so the space [fails the countable chain condition](countable-chain-condition.md).
