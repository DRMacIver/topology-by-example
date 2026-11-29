---
name: Compact subsets are countable
status: lean
lean: TopologyByExample.SorgenfreyLine.countable_of_isCompact
order: 4
references:
  - {source: steen-seebach-2e, locator: "Example 51"}
---
## Statement

Every compact subset of $\mathbb{S}$ is countable.

## Proof

Let $C$ be a compact subset of $\mathbb{S}$.

*Claim 1: for each $x \in \mathbb{R}$ there is a rational $q_x < x$ such that
every $y \in C$ with $y < x$ satisfies $y < q_x$.* The ray $(-\infty, x)$ is
closed in $\mathbb{S}$, since its complement $[x, \infty)$ is a union of basic
intervals $[a, b)$. So $L = C \cap (-\infty, x)$ is a closed subset of $C$, and
hence compact. If $L$ is empty, any rational $q_x < x$ will do. Otherwise $L$
has a greatest element $m$. Indeed, if it had none, the sets $(-\infty, y)$,
$y \in L$, which are open in $\mathbb{S}$, would cover $L$. Finitely many of
them, $(-\infty, y_1), \dots, (-\infty, y_k)$, would then cover $L$, but the
largest $y_i$ lies in $L$ and in none of them. Since $m < x$, choose a rational
$q_x$ with $m < q_x < x$. Every $y \in C$ with $y < x$ lies in $L$, so
$y \le m < q_x$.

*Claim 2: the map $x \mapsto q_x$ is strictly increasing on $C$.* Let $x < y$ in
$C$. Then $q_x < x$, and $x < q_y$ by Claim 1 for $y$, since $x \in C$ and
$x < y$. So $q_x < q_y$.

By Claim 2 the map $x \mapsto q_x$ is an injection of $C$ into $\mathbb{Q}$, so
$C$ is countable. $\blacksquare$
