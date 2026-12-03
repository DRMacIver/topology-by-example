---
name: A bounded metric that is not totally bounded
status: lean
lean: TopologyByExample.BoundedMetrics.real_fraction_not_totallyBounded
references:
  - {source: steen-seebach-2e, locator: 'Example 134, item 3, p. 151'}
---
## Statement

The real line with the [fractional bounded metric](../../../theorems/fractional-bounded-metric.md)
$\delta(x, y) = |x - y| / (1 + |x - y|)$ is not totally bounded: it has no
finite cover by $\delta$-balls of radius $1/2$.

## Proof

Because $t \mapsto t / (1 + t)$ is strictly increasing on $[0, \infty)$ with
value $1/2$ at $t = 1$, the inequality $\delta(x, y) < 1/2$ is equivalent to
$|x - y| < 1$. Thus each open $\delta$-ball of radius $1/2$ is an ordinary open
interval $(x - 1, x + 1)$. Any finite union of bounded intervals is bounded and
therefore cannot cover $\mathbb{R}$. $\blacksquare$
