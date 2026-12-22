---
name: Under GCH, neighbourhoods of nonisolated points in a Toronto space meet
kind: general
concerns: {properties: [toronto, has-isolated-point, finite, t2]}
axioms: [gch]
status: lean
lean: TopologyByExample.TorontoTraces.meet
---
## Statement

Assume [GCH](../axioms/gch.md). Two nonisolated points of an
infinite [Toronto space](../properties/toronto.md) cannot have
disjoint open neighbourhoods.

## Proof

Suppose $x\in U$ and $y\in V$ with $U,V$ disjoint and open.
At least one of $U,V$ has complement of full cardinality.
Retaining this complement and just one point of the open set
gives a homeomorphic subspace with an isolated point. Thus $X$
has isolated points.

Write $I$ for their [dense set](toronto-isolates-dense.md).
Then $x\in\overline{U\cap I}$. If both points are nonisolated,
[uniformity of labels](gch-toronto-uniform-traces.md) gives
$y\in\overline{U\cap I}$ as well, contradicting the choice of $V$. $\blacksquare$
