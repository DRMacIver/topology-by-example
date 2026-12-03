---
value: true
status: lean
lean: TopologyByExample.DuncanSpace.cardinalityContinuum
---
Since $X$ is [second countable](second-countable.md) and Hausdorff (being
[metrizable](metrizable.md)), it has cardinality at most $\mathfrak{c}$. For the reverse
inequality, map each binary sequence $b \in \{0, 1\}^{\mathbb{N}}$ to the sequence $x$ defined
by $x_i = (i + 1)^2 + b_i$. For every $i \in \mathbb{N}$,
$$x_i \le (i + 1)^2 + 1 < (i + 2)^2 \le x_{i+1},$$
so $x$ is strictly increasing with positive integer terms, and $x_i \ge (i + 1)^2$ implies
that $x$ has [asymptotic density $0$](results/quadratic-density-zero.md), placing $x$ in $X$.
Since $b_i = x_i - (i + 1)^2$ recovers $b$ from $x$, this map is an injection from
$\{0, 1\}^{\mathbb{N}}$ into $X$, giving $|X| \ge 2^{\aleph_0} = \mathfrak{c}$. Hence
$|X| = \mathfrak{c}$. $\blacksquare$
