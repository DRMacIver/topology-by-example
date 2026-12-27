---
name: A curve from a map with finite inverse images of proper closed sets
kind: general
concerns: {properties: [contractible, has-cofinite-topology]}
status: lean
lean: TopologyByExample.CommonLimit.exists_curve_of_finite_preimages
---
## Statement

Suppose $i:Y\to X$ is a function from a set $Y$ into a space $X$.
Assume $|Y|$ is at least the [compact partition number](compact-partition-number.md)
and $i^{-1}(F)$ is finite for every proper closed set $F$ of $X$.
There is a continuous $g:\mathbb R\to X$ such that $g(t)$ tends to
every point of $X$ as $t\to+\infty$.

## Proof

Take a [function with compact fibres](compact-partitions-real-line.md)
$p:\mathbb R\to Y$. Put $g=i\circ p$. For each proper closed set $F$,
$$
g^{-1}(F)=\bigcup_{y\in i^{-1}(F)}p^{-1}(\{y\})
$$
is compact as a finite union of compact sets. In particular it is
closed, so $g$ is continuous. It is also bounded above. Applying this
to the complement of any nonempty open set shows that the open set
contains a tail of $g$. $\blacksquare$
