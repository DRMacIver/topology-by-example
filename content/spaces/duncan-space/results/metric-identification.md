---
name: The density graph and the metric topology
status: lean
lean: TopologyByExample.DuncanSpace.nhds_hasBasis_sourceDistance
---
## Statement

For every $x \in X$, the open balls $\{y \in X : d(x, y) < r\}$ ($r > 0$) form a neighbourhood
base at $x$ for the subspace topology of the graph $x \mapsto (x, \delta(x))$ in
$\mathbb{N}^{\mathbb{N}} \times \mathbb{R}$.

## Proof

In the product topology on $\mathbb{N}^{\mathbb{N}} \times \mathbb{R}$, a basic neighbourhood
of $(x, \delta(x))$ consists of all $y \in X$ agreeing with $x$ on the first $n$ coordinates
($y_i = x_i$ for $i < n$) and satisfying $|\delta(y) - \delta(x)| < \varepsilon$, for some
$n \in \mathbb{N}$ and $\varepsilon > 0$. Write $p(x, y)$ for the first-difference term
of $d(x, y)$, namely $0$ if $x = y$ and $1/(k(x, y) + 1)$ if $x \ne y$. Agreement on all
$i < n$ implies $p(x, y) \le 1/(n + 1)$, while $p(x, y) < 1/(n + 1)$ implies $y_i = x_i$ for
all $i < n$.

*Every graph neighbourhood contains a $d$-ball.* Given parameters $n$ and $\varepsilon > 0$,
let $r = \min(1/(n + 1), \varepsilon)$. If $d(x, y) < r$, then both $p(x, y) < 1/(n + 1)$ and
$|\delta(y) - \delta(x)| < \varepsilon$, so $y$ lies in the graph neighbourhood.

*Every $d$-ball contains a graph neighbourhood.* Given $r > 0$, choose $n \in \mathbb{N}$ with
$1/(n + 1) < r/2$. Any $y \in X$ agreeing with $x$ on all $i < n$ and satisfying
$|\delta(y) - \delta(x)| < r/2$ then satisfies $d(x, y) \le 1/(n + 1) + |\delta(y) - \delta(x)|
< r$. $\blacksquare$
