---
value: false
status: lean
lean: TopologyByExample.DoubleFan.not_connectedQuasicomponents
lean_proof: "TopologyByExample.DoubleFan.not_connectedQuasicomponents (A := ℕ)"
---
Any neighbourhoods of $v_0$ and $v_1$ contain a common block
in row zero. Thus no clopen set separates the vertices.

Each $B_{n,k}$ is clopen, so the component of $v_0$ misses all
these blocks. The remaining subspace consists of the two disjoint
relatively open sets $\{v_0\}\cup E_0$ and $\{v_1\}\cup E_1$.
Indeed, each becomes open in the whole space on adding every
$B_{n,k}$. Thus $v_1$ lies outside the component of $v_0$. $\blacksquare$
