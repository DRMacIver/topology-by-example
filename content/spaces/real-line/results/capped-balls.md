---
name: The closure of an open ball can be smaller than the closed ball
status: lean
lean: TopologyByExample.BookIllustrations.capped_balls
references:
  - {source: steen-seebach-2e, locator: 'Example 134, item 6, p. 152'}
---
## Statement

For the [truncated bounded metric](../../../theorems/truncated-bounded-metric.md)
$\delta(x, y) = \min\{|x - y|, 1\}$ on $\mathbb{R}$,
$$B_\delta(0, 1) = (-1, 1), \qquad
\overline{B_\delta(0, 1)} = [-1, 1], \qquad
\{x \in \mathbb{R} : \delta(x, 0) \le 1\} = \mathbb{R}.$$

## Proof

The strict inequality $\min\{|x|, 1\} < 1$ holds exactly when $|x| < 1$, so
$B_\delta(0, 1) = (-1, 1)$. Because $\delta$ induces the usual topology on
$\mathbb{R}$, the closure of $(-1, 1)$ in this metric is $[-1, 1]$. On the
other hand, $\min\{|x|, 1\} \le 1$ holds for every $x \in \mathbb{R}$, so the
closed $\delta$-ball of radius $1$ about $0$ is all of $\mathbb{R}$.
$\blacksquare$
