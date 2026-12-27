---
property: countably-paracompact
when: [inseparable-sides]
value: false
status: lean
lean: TopologyByExample.MooreGraphs.Data.InseparableSides.not_countablyParacompact
lean_proof: 'TopologyByExample.MooreGraphs.Data.InseparableSides.not_countablyParacompact h_inseparable_sides'
---
Let $a,b:W\to V$ be the two injections, with
$|W|>\kappa\ge\aleph_0$. Partition $W$ into countably many parts
$W_j$ of size $|W|$. Take $F_n$ to be the set of vertices with
labels in $\bigcup_{j\ge n}a[W_j]$. These are
[closed](../results/vertices.md), decrease and have empty intersection.

For any open $G_n\supseteq F_n$, the complement of
$\overline{G_n}$ contains at most $\kappa$ vertices of the second
side. Otherwise these two open sets would give
[disjoint stars](../results/two-sets.md) across large parts of the sides.
The countable union of the exceptions still has size at most $\kappa$,
so some vertex belongs to every $\overline{G_n}$.
This contradicts the [decreasing closed set property](../../../theorems/countably-paracompact-decreasing-closed-sets.md). $\blacksquare$
