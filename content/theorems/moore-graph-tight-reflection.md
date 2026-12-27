---
name: 'Metrizability reflection for regular spaces of countable tightness'
kind: general
concerns:
  properties: [countable-tightness, regular, t1, collectionwise-hausdorff, metrizable]
status: lean
lean: TopologyByExample.MooreGraphs.tightMetricReflection_iff
---
## Statement

For every infinite cardinal $\kappa$, the following assertion
is equivalent to [collectionwise Hausdorff reflection $R(\kappa)$](moore-graph-moore-failure.md).

> A regular $T_1$ space of countable tightness is metrizable
> if all its subspaces of size at most $\kappa$ are metrizable.

## Proof

*Sufficiency of $R(\kappa)$.* First obtain
[first countability](moore-graph-character.md).
Then apply [metrization by a strong development](moore-graph-metric-reflection.md).

*Necessity of $R(\kappa)$.* Its failure gives a
[nonmetrizable graph with metrizable small subspaces](moore-graph-reflection-transfer.md).
It is a [Moore space](../families/moore-graphs/values/moore-space.md),
hence regular and $T_1$. It has countable tightness because
it is [first countable](../families/moore-graphs/values/first-countable.md).
Indeed a point in a closure is the limit of a sequence in
the set, whose countable range suffices. Thus the graph
contradicts the assertion. $\blacksquare$
