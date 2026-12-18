---
name: Dense isolated points in countable semiregular spaces with compact neighbourhoods
kind: general
status: lean
lean: TopologyByExample.dense_isolated_of_countable_semiregular_weaklyLocallyCompact
concerns:
  properties: [t1, semiregular, countable, weakly-locally-compact, has-isolated-point]
---
## Statement

The isolated points are dense in every [countable](../properties/countable.md),
[$T_1$](../properties/t1.md), [semiregular](../properties/semiregular.md),
[weakly locally compact](../properties/weakly-locally-compact.md) space.

## Proof

Suppose some nonempty open set $U$ contains no isolated point. Given a
nonempty open $V\subseteq U$ and any $y\in X$, we can find a nonempty
open subset of $V$ whose closure misses $y$. Indeed, choose $z\in V$
different from $y$, which is possible since $V$ cannot be a singleton.
As $\{z\}$ is closed, semiregularity gives a regular open neighbourhood
$R$ of $y$ missing $z$. If $V\subseteq\overline R$, then
$V\subseteq\operatorname{int}\overline R=R$, a contradiction. Thus
$V\setminus\overline R$ is nonempty, and its closure misses $R$.

Enumerate $X$ as $y_0,y_1,\ldots$, allowing repetitions. Take a compact
neighbourhood $K$ of a point of $U$ and put
$V_0=U\cap\operatorname{int}K$. Recursively choose nonempty open
$V_{n+1}\subseteq V_n$ with $y_n\notin\overline{V_{n+1}}$.
The sets $K\cap\overline{V_n}$ are decreasing nonempty closed subsets
of $K$, so compactness gives a point in their intersection. Yet every
point of $X$ was excluded at some stage. $\blacksquare$
