---
name: 'A perfectly normal metacompact Moore space without collectionwise Hausdorffness'
kind: general
concerns:
  properties: [normal, perfectly-normal, moore-space, metacompact, collectionwise-hausdorff, metrizable]
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.MooreGraphs.Branches.example_of_ma
---
## Statement

Assume [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md).
There is a set $T$ of $\aleph_1$ binary sequences for which the space
of the [graph of branch tips](moore-graph-branch-criterion.md)
has size $\aleph_1$ and is a perfectly normal
metacompact Moore space with a point-countable basis. It is
neither collectionwise Hausdorff nor metrizable.

## Proof

Take any set $T$ of $\aleph_1$ binary sequences. We have [$\aleph_1<\mathfrak p$](ma-aleph-one-pseudointersection.md).
Since Cantor space is second countable and $T_1$, the set
$T$ is [a $Q$-set](q-sets-below-pseudointersection.md).
It follows that the graph is [normal](moore-graph-branch-criterion.md),
hence [perfectly normal](../families/moore-graphs/values/perfectly-normal.md).
No cutoff [separates all its vertices](moore-graph-unseparated-branches.md),
so it is [not collectionwise Hausdorff](../families/moore-graphs/values/not-collectionwise-hausdorff.md)
and hence not [metrizable](../families/moore-graphs/results/metrizability.md).

The [cardinality formula](../families/moore-graphs/results/cardinality.md)
gives size $\aleph_1$. Every graph of this form is a
[metacompact](../families/moore-graphs/values/metacompact.md)
[Moore space](../families/moore-graphs/values/moore-space.md)
with a [point-countable basis](../families/moore-graphs/results/point-countable.md). $\blacksquare$
