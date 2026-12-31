---
property: countable-tightness
value: false
status: lean
lean: TopologyByExample.Alpha.Torus.Input.not_countably_tight
lean_proof: 'TopologyByExample.Alpha.Torus.Input.not_countably_tight b.input'
---
Zero lies in the closure of the set of rows, which is dense.
For any countable set of rows choose a countable set $J$ of their
indices. By the [prescription condition](../index.md) choose $j$ with
$v_j(i)=1/2$ for every $i\in J$. By symmetry all these rows have value
$1/2$ at coordinate $j$ in the second factor. This closed condition
excludes zero, so no countable set of rows has zero in its closure. $\blacksquare$
