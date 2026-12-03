---
name: Truncation gives an equivalent bounded metric
kind: general
status: lean
lean: TopologyByExample.BoundedMetrics.cappedMetric_spec
references:
  - {source: steen-seebach-2e, locator: 'Example 134, item 5, pp. 151–152'}
---
## Statement

For any metric space $(X, d)$, the formula
$$\Delta(x, y) = \min\{d(x, y), 1\}$$
defines a metric on $X$ bounded above by $1$ that induces the same topology as $d$.

## Proof

Nonnegativity, symmetry and the vanishing condition $\Delta(x, y) = 0 \iff x = y$ follow immediately from the corresponding properties of $d$, and $\Delta(x, y) \le 1$ by definition. For the triangle inequality, let $x, y, z \in X$ and write $a = d(x, y)$ and $b = d(y, z)$. If $a \ge 1$ or $b \ge 1$, then
$$\Delta(x, y) + \Delta(y, z) = \min\{a, 1\} + \min\{b, 1\} \ge 1 \ge \Delta(x, z).$$
Otherwise $a < 1$ and $b < 1$, so
$$\Delta(x, y) + \Delta(y, z) = a + b \ge d(x, z) \ge \Delta(x, z).$$

For every $x \in X$ and every $r \in (0, 1]$, we have $\Delta(x, y) < r$ if and only if $d(x, y) < r$, so the open $\Delta$-ball and open $d$-ball of radius $r$ centred at $x$ coincide. Since the open balls of radius in $(0, 1]$ form a neighbourhood base at each point for both metrics, $\Delta$ and $d$ induce the same topology on $X$. $\blacksquare$
