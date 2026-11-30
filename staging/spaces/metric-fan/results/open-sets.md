---
name: The neighbourhoods of the vertex
status: lean
lean: TopologyByExample.MetricFan.isOpen_iff
order: 1
---
## Statement

A set $U \subseteq X$ is open if and only if, in case $v \in U$, there is $N$ such that
$U$ contains every spine $S_m$ with $m \ge N$.

## Proof

Every point other than $v$ is [isolated](../almost-discrete.md), so $U$ is open if and
only if, in case $v \in U$, it contains the points of $X$ within some distance
$\varepsilon > 0$ of $v$. Measure distance by the larger of the differences of the
coordinates; the point $p_{m,n}$ is then at distance exactly $1/m$ from $v$, since
$1/(mn) \le 1/m$.

*If $U$ contains the points within $\varepsilon$ of $v$.* Choose $N$ with
$1/N < \varepsilon$. For $m \ge N$ every point of $S_m$ is at distance
$1/m \le 1/N < \varepsilon$ from $v$, so $S_m \subseteq U$.

*If $U$ contains $v$ and every $S_m$ with $m \ge N$.* A point $p_{m,n}$ at distance
less than $1/N$ from $v$ has $1/m < 1/N$, so $m > N$ and $p_{m,n} \in U$. So $U$
contains the points within $1/N$ of $v$. $\blacksquare$

So the metric fan can be described without the plane: it is the set
$\{v\} \cup \{(m, n) : m, n \ge 1\}$ in which every point other than $v$ is isolated and
the neighbourhoods of $v$ are the sets containing $v$ and all but finitely many whole
spines $\{m\} \times \{1, 2, \dots\}$.
