---
name: 'Countable tightness of a cofinite layer extension'
kind: transfer
operator: cofinite-layer
rule: iff-all
property: countable-tightness
status: lean
lean: TopologyByExample.CofiniteLayer.countablyTightSpace_iff
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$ has
[countable tightness](../properties/countable-tightness.md) if and only if
$X$ has countable tightness.

## Proof

*From $X$ to $L(X)$.* Suppose $X$ has countable tightness and
$z\in\overline S$ in $L(X)$. If $S\setminus X$ is infinite, a sequence
of distinct points in it
[converges to $z$](cofinite-layer-unique-sequential-limits.md), giving
the required countable subset. Otherwise $S\setminus X$ is finite and
closed. If it contains $z$, use $\{z\}$. If it does not, $z$ belongs to
the closure of $S\cap X$ in the closed subspace $X$. Countable tightness
there supplies a countable subset of $S\cap X$ whose closure contains $z$.

*From $L(X)$ to $X$.* For $S\subseteq X$, its closure in $X$ is the trace
of its closure in $L(X)$. A countable subset witnessing closure at any
$x\in X$ in the extension therefore works in $X$. $\blacksquare$
