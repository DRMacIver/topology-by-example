---
value: true
status: lean
lean: TopologyByExample.BernsteinDouble.compactSetsCountable
---
## Proof

Let $S$ be compact. The projection $P=p(S)$ is compact and hence
closed in $K$. The points labelled $*$ form a closed set, so their
intersection with $S$ is compact. Its projection $F=P\setminus B$
is therefore also closed in $K$.

Any closed set in $K$ contained in $B$ or in $K\setminus B$ is
countable. Indeed, its intersection with the line is closed in
$\mathbb R$ and misses one of the two parts of the
[Bernstein partition](../bernstein-set/index.md). This takes care of
$F$. Since $K$ is metrizable, $P\setminus F$ is a countable union of
closed sets, each contained in $B$ and hence countable too.
Thus $P$ is countable. Its fibres have at most two points each,
so $S$ is countable. $\blacksquare$
