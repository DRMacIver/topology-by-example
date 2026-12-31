---
value: true
status: lean
lean: TopologyByExample.FiniteEnds.Three.alpha_four
lean_proof: >-
  TopologyByExample.FiniteEnds.Three.alpha_four TopologyByExample.MADSlicing.labelledFamily
  (TopologyByExample.FiniteEnds.Blocks.linear TopologyByExample.FiniteEnds.Three.chosen)
---
Only the $p_i$ admit converging infinite sets. Indeed any set of
natural numbers converging to $y$ meets each member of $\mathcal M$
finitely and so is finite by maximality.

Consider infinite sets $S_n$ converging to $p_i$ and discard
the three added points. Write $U=\bigcup_n S_n$. Each row
meets each member of $\mathcal M_i$ in only finitely many points.

If only finitely many members of $\mathcal M_i$ meet $U$ infinitely,
remove all those members from $U$. The remainder still meets every
row infinitely and converges to $p_i$.

Otherwise choose distinct $B_k\in\mathcal M_i$ meeting $U$ infinitely.
Put
$$
 W=\bigcup_k\left((B_k\cap U)\setminus\bigcup_{j\le k}S_j\right).
$$
This set meets each $B_k$ infinitely and each $S_j$ finitely.
The labelling gives some $E\in\mathcal M_{1-i}$ meeting $W$
infinitely. Now $E\cap W$ converges to $p_i$ by almost disjointness
and must meet infinitely many rows. $\blacksquare$
