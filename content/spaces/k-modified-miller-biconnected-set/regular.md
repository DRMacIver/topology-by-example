---
value: false
status: lean
lean: TopologyByExample.S2MillerRefinements.KModifiedMiller.not_regularSpace
lean_proof: TopologyByExample.S2MillerRefinements.KModifiedMiller.not_regularSpace required_pos_ch
---
## Proof

The set $K = \{c_n : n \in \mathbb{N}\}$ is closed in $M_K$ because $M_K \setminus K = \emptyset \cup (M \setminus K)$ is open in $M_K$, and $p_0 \notin K$. Suppose for contradiction that $M_K$ is regular. Then there exist a closed neighbourhood $C$ of $p_0$ in $M_K$ disjoint from $K$ and an open neighbourhood $U$ of $p_0$ in $M_K$ with $U \subseteq C$. Write $U = V_1 \cup (V_2 \setminus K)$ and $M_K \setminus C = W_1 \cup (W_2 \setminus K)$ with $V_1, V_2, W_1, W_2$ open in $M$.

Because $p_0 \in U$, we have $p_0 \in V_1 \cup V_2$. Because $K \subseteq M_K \setminus C$, every point of $K$ lies in $W_1 \cup (W_2 \setminus K)$, hence in $W_1$. Since $c_n \to p_0$ in $M$ and $V_1 \cup V_2$ is an open neighbourhood of $p_0$ in $M$, there exists $N \in \mathbb{N}$ such that $c_N \in V_1 \cup V_2$. Then $c_N \in (V_1 \cup V_2) \cap W_1$, so $(V_1 \cup V_2) \cap W_1$ is a nonempty open subset of $M$. Because $M \setminus K$ is dense in $M$, there exists a point $y \in ((V_1 \cup V_2) \cap W_1) \setminus K$. Then $y \in V_1 \cup (V_2 \setminus K) = U \subseteq C$ and $y \in W_1 \subseteq M_K \setminus C$, a contradiction. $\blacksquare$
