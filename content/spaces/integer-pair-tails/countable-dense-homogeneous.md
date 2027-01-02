---
value: false
status: lean
lean: TopologyByExample.PairTails.not_countableDenseHomogeneousSpace
---
Let $K$ be the set of all $x\in X$ with $x_n'=0$ for all $n$. We use three facts
[proved for the nonexistence of a group structure](admits-topological-group-structure.md): $K$ is a nonempty countable
closed set without isolated points, $P$ is dense in $X$, and no set of the former kind is contained in $P$.

The space $X$ is separable and metrizable. So there are a countable dense subset $D$ of $X$ and a countable dense subset $E$ of
$P$, and $E$ is dense in $X$. Suppose that a homeomorphism $h$ of $X$ maps the countable dense set $K\cup D$ onto $E$.
Then $h(K)\subseteq P$ is a nonempty countable closed set without isolated points, a contradiction. $\blacksquare$
