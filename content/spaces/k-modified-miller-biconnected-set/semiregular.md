---
value: false
status: lean
lean: TopologyByExample.MediumCluster4MainClosures.KModifiedMillerClosures.not_semiregularSpace
lean_proof: TopologyByExample.MediumCluster4MainClosures.KModifiedMillerClosures.not_semiregularSpace required_pos_ch
---
## Proof

The set $U_0 = M \setminus K$ is an open neighbourhood of the distinguished point $p_0$. For any open neighbourhood $U = V \cup (W \setminus K)$ of $p_0$ contained in $U_0$, the set $V \cup W$ is an open neighbourhood of $p_0$ in $M$ and therefore contains a tail of the sequence $K$. Because $M \setminus K$ is dense in $M$, the closure of $U$ in $M_K$ contains all of $V \cup W$, which is open in $M_K$; hence $\operatorname{int}(\overline{U})$ meets $K$ and is not contained in $U_0$. $\blacksquare$
