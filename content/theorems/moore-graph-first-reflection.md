---
name: 'Two equivalent reflection principles for first countable Hausdorff spaces'
kind: general
concerns:
  properties: [first-countable, t2, collectionwise-hausdorff, metrizable]
status: lean
lean: TopologyByExample.MooreGraphs.firstMetricReflection_iff
references:
  - source: shelah-1994-cwh-remarks
    locator: 'Theorem 4.8'
    note: 'An equivalence of this kind, with a brief proof.'
---
## Statement

For every infinite cardinal $\kappa$, the following assertion
is equivalent to [collectionwise Hausdorff reflection $R(\kappa)$](moore-graph-moore-failure.md).

> A first countable Hausdorff space is metrizable if all its
> subspaces of size at most $\kappa$ are metrizable.

## Proof

*Sufficiency of $R(\kappa)$.* Use
[metrization by a strong development](moore-graph-metric-reflection.md),
which needs only $T_1$ in place of Hausdorffness.

*Necessity of $R(\kappa)$.* Its failure gives a
[nonmetrizable graph with metrizable small subspaces](moore-graph-reflection-transfer.md).
The graph is [first countable](../families/moore-graphs/values/first-countable.md)
and [Hausdorff](../families/moore-graphs/values/t2.md),
contradicting the assertion. $\blacksquare$
