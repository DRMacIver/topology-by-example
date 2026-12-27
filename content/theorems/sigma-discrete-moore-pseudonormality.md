---
name: 'Pseudonormality of σ-discrete collectionwise Hausdorff Moore spaces'
kind: general
status: lean
lean: TopologyByExample.Forcing.PropertyDCohen.moore_cases
references:
  - source: van-douwen-wage-1979-small-subsets
    locator: 'Lemma 3.2, p. 106, and Section 3.4, pp. 107–108'
    note: 'The source relates this existence question to property D. Here the positive direction uses the column sequence example directly.'
  - source: dow-2005-property-d-pseudonormality
    locator: 'Theorem 1, p. 370'
    note: 'With the argument of Section 3.4 of van Douwen and Wage, this gives the statement in the Cohen extension.'
---
## Statement

Suppose $X$ is a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[Moore space](../properties/moore-space.md) and is a countable union
of discrete subspaces. Under the
[countable test principle](cohen-countable-tests.md) every such $X$
is [pseudonormal](../properties/pseudonormal.md). Under
[$\mathfrak d=\aleph_1$](../axioms/dominating-number-aleph-one.md)
some such $X$ fails pseudonormality. Each hypothesis holds in a
countable transitive model of ZFC.

## Proof

*Under the countable test principle.* The space has
[property D](sigma-discrete-moore-property-d.md). A Moore space is
regular Hausdorff and first countable, so the
[discrete test](property-d-pseudonormality.md) gives pseudonormality.

*At $\mathfrak d=\aleph_1$.* The
[column sequence example](property-d-consistency.md) failing
pseudonormality is a [Moore space](../families/column-sequences/values/moore-space.md)
with a [countable closed discrete cover](../families/column-sequences/results/discrete-cover.md).
The finite selections also give
[collectionwise Hausdorffness](../families/column-sequences/results/collectionwise-hausdorff.md).
The same [two models](property-d-consistency.md) apply here. $\blacksquare$
