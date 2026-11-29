---
name: Half-open intervals are clopen
status: lean
lean: TopologyByExample.SorgenfreyLine.isClopen_Ico
order: 2
references:
  - {source: steen-seebach-2e, locator: "Example 51"}
---
## Statement

For all $a, b \in \mathbb{R}$, the interval $[a, b) = \{x : a \le x < b\}$ is
both open and closed in $\mathbb{S}$.

## Proof

For $x \in \mathbb{R}$, the rays
$$[x, \infty) = \bigcup_{n \ge 1} [x, x + n), \qquad (-\infty, x) = \bigcup_{n \ge 1} [x - n, x)$$
are unions of basic intervals, so they are open. They are complementary, so each
is also closed.

The set $[a, b)$ is open: it is a basic interval if $a < b$, and empty
otherwise. It is closed, being the intersection $[a, \infty) \cap (-\infty, b)$
of two closed sets. $\blacksquare$
