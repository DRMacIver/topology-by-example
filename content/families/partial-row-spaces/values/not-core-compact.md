---
property: core-compact
value: false
when: [dense, uncountable-cofinality, few]
status: lean
lean: TopologyByExample.InitialRows.rows_obstruct
---
Both $\aleph_0$ and $|D|$ are less than $\operatorname{cf} L$.
A subset of $L$ of size $\max(\aleph_0,|D|)$ therefore lies inside
some $L_{<a}$. Core-compactness would imply
$2^{|L_{<a}|}\le |D|$ by the
[projection bound](../results/projection.md), contrary to Cantor's
theorem. $\blacksquare$
