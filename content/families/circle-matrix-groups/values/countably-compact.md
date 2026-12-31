---
property: countably-compact
value: false
status: lean
lean: TopologyByExample.Alpha.Torus.Input.not_countably_compact
lean_proof: 'TopologyByExample.Alpha.Torus.Input.not_countably_compact b.input'
---
Choose a sequence of rows $r_{i_n}$ with distinct indices.
For any $p=(g,0)+\sum_i w(i)r_i$ in $H$, choose $j$ with
$v_j(i)=0$ on the finite support of $w$ and $v_j(i_n)=1/2$ whenever
$i_n$ is outside that support. These are countably many compatible
[prescriptions](../index.md). By symmetry the second component of
$p$ has value zero at $j$, while eventually the second components
of the rows have value $1/2$ there. Thus $p$ is not a cluster point.
In a countably compact space the closures of the tails of every
sequence have nonempty intersection. $\blacksquare$
