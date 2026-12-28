---
property: small-diagonal
when: [maximal, paired]
value: false
status: lean
lean: TopologyByExample.LadderSystems.Data.not_smallDiagonal
lean_proof: 'TopologyByExample.LadderSystems.Data.not_smallDiagonal A h_maximal h_paired'
---
Let $\sigma$ be a fixed-point-free involution of the nodes
preserving each ladder. Consider the uncountable set of pairs
$(u,\sigma(u))$ for $u\in N$. By maximality, in any uncountable
subfamily there are infinitely many first coordinates on a single
ladder $s_i$. Their partners are distinct nodes on $s_i$ as well.
Every basic neighbourhood of $p_i$ contains all but finitely many
nodes of $s_i$, so $(p_i,p_i)$ belongs to the closure of the
subfamily. $\blacksquare$
