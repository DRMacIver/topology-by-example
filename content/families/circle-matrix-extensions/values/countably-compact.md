---
property: countably-compact
value: false
status: lean
lean: TopologyByExample.Alpha.Torus.Input.not_countably_compact
lean_proof: 'TopologyByExample.Alpha.Torus.Input.not_countably_compact (TopologyByExample.Alpha.Torus.Branch.input h)'
---
Choose rows $r_{i_n}$ with distinct indices. Given
$p=(x,0)+\sum_i w(i)r_i$, prescribe $v_j$ to be zero on the support
of $w$ and $1/2$ on all $i_n$ outside that support. Symmetry makes
the second component at $j$ zero for $p$ and eventually $1/2$ for
the rows. This excludes $p$ as a cluster point. In a countably compact
space the closed tails of a sequence, obtained by taking closures,
have nonempty intersection. $\blacksquare$
