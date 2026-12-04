---
value: false
status: lean
lean: TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS.not_totallySeparatedSpace
lean_proof: TopologyByExample.Conj3ScatteredNormalZD.SpaceNotTS.not_totallySeparatedSpace required_pos_diamond
---
## Proof

Suppose for contradiction that $Y'$ is totally separated. Since $p_A$ and $p_B$ are distinct points of $Y'$, there exist disjoint open sets $U, V \subseteq Y'$ with $U \cup V = Y'$, $p_A \in U$, and $p_B \in V$. Then $U$ is clopen in $Y'$, so its preimage $C = (q')^{-1}(U)$ is clopen in $X$, contains $A = (q')^{-1}(\{p_A\})$, and is disjoint from $B = (q')^{-1}(\{p_B\})$. This contradicts the fact that $A$ and $B$ cannot be separated by any clopen subset of $X$. $\blacksquare$
