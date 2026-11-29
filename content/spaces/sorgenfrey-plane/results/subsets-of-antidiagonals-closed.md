---
name: Every subset of an antidiagonal is closed
status: lean
lean: TopologyByExample.SorgenfreyLine.isClosed_of_subset_antidiagonal
order: 2
references:
  - {source: steen-seebach-2e, locator: "Example 84"}
---
## Statement

Let $c \in \mathbb{R}$. Every set $A \subseteq \mathbb{S} \times \mathbb{S}$ all
of whose points $(x, y)$ satisfy $x + y = c$ is closed in
$\mathbb{S} \times \mathbb{S}$.

## Proof

Let $(x, y) \in \overline{A}$. We show that $(x, y) \in A$. Since $A$ lies in the
antidiagonal $L_c = \{(x, y) : x + y = c\}$, which is
[closed](antidiagonals-closed.md), the point $(x, y)$ lies in $L_c$, so
$x + y = c$.

The quadrant $Q = [x, \infty) \times [y, \infty)$ is open in
$\mathbb{S} \times \mathbb{S}$, being the product of two open sets
$[x, \infty) = \bigcup_{n \ge 1} [x, x + n)$ and
$[y, \infty) = \bigcup_{n \ge 1} [y, y + n)$. It contains $(x, y)$, so it meets
$A$ in some point $(x', y')$. Then $x' \ge x$, $y' \ge y$ and
$x' + y' = c = x + y$, so $x' = x$ and $y' = y$. Hence $(x, y) \in A$.
$\blacksquare$
