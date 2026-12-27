---
name: 'From normality without collectionwise Hausdorffness to a metacompact Moore space'
kind: general
concerns:
  properties: [normal, collectionwise-hausdorff, perfectly-normal, moore-space, metacompact, metrizable]
status: lean
lean: TopologyByExample.MooreGraphs.normal_graph
---
## Statement

If there is a first countable normal $T_1$ space which is not
collectionwise Hausdorff, there is a
[graph](../families/moore-graphs/index.md) whose space is a
nonmetrizable perfectly normal metacompact Moore space.

## Proof

Take a closed discrete $D$ without a disjoint expansion.
At each $x\in D$ choose a decreasing open local basis whose
first term has closure missing $D\setminus\{x\}$. This is
possible by normality since every subset of $D$ is closed.
The [recording graph](moore-graph-recording.md) has no cutoff
separating all its labels, so is
[nonmetrizable](../families/moore-graphs/results/metrizability.md).

Any two disjoint subsets of $D$ have disjoint open
neighbourhoods, hence [disjoint stars across them](moore-graph-recorded-pairs.md).
The graph is therefore [normal](../families/moore-graphs/results/normality.md)
and [perfectly normal](../families/moore-graphs/values/perfectly-normal.md).
It is a [metacompact](../families/moore-graphs/values/metacompact.md)
[Moore space](../families/moore-graphs/values/moore-space.md). $\blacksquare$
