---
property: finite-dimensional
value: true
status: lean
lean: TopologyByExample.FiniteLevels.Point.finite_dim
lean_proof: 'TopologyByExample.FiniteLevels.Point.finite_dim'
---
Choose for each $s$ a member of the given finite open cover
which contains $s$. Intersect this member with the clopen set
of all supersets of $s$, then take unions according to the chosen
member. This gives an open shrinking. At $t$ each index of the
shrinking that occurs comes from some $s\subseteq t$ and hence
there are at most $2^n$ such indices. $\blacksquare$
