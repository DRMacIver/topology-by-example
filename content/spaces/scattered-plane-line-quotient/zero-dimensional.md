---
value: false
status: lean
lean: TopologyByExample.CHScattered.Single.not_zeroDimensionalSpace
lean_proof: TopologyByExample.CHScattered.Single.not_zeroDimensionalSpace required_pos_ch
---
## Proof

Since the vertical line $B$ is closed in $X$ and disjoint from $A$, the set $W = Y \setminus q(B)$ is an open neighbourhood of $p_0$ in $Y$. Suppose for contradiction that $Y$ is zero-dimensional. Then there exists a clopen set $K \subseteq Y$ with $p_0 \in K \subseteq W$. Its preimage $C = q^{-1}(K)$ is clopen in $X$, contains $A = q^{-1}(\{p_0\})$, and is disjoint from $B$. This contradicts the fact that $A$ and $B$ cannot be separated by any clopen subset of $X$. $\blacksquare$
