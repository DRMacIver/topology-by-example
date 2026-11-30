---
name: A set is dense if and only if it is cofinal
status: lean
lean: Topology.IsUpperSet.dense_iff
order: 4
---
## Statement

Let $X$ be a linearly ordered set with its closed-ray topology. A set $S \subseteq X$ is dense if
and only if it is cofinal: every $x \in X$ has some $s \in S$ with $x \le s$.

## Proof

The closed sets are the lower sets, so the closure of $S$ is the smallest lower set containing
$S$, the set of points lying below some point of $S$. This is all of $X$ exactly when $S$ is
cofinal. $\blacksquare$

In particular the space is separable if and only if $X$ has a countable cofinal subset.
