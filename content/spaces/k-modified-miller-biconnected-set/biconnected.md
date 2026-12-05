---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.KModifiedMiller.biconnectedSpace
lean_proof: TopologyByExample.S2MillerRefinements.KModifiedMiller.biconnectedSpace required_pos_ch
---
## Proof

We show that $M_K$ is connected and that no two disjoint connected subsets of $M_K$ each contain at least two points.

*Connectedness.* Suppose $M_K = U_1 \cup U_2$ with $U_1, U_2$ nonempty and open in $M_K$. Write $U_i = V_i \cup (W_i \setminus K)$ with $V_i, W_i$ open in $M$, and set $O_i = V_i \cup W_i$. Then $O_1, O_2$ are nonempty open sets in $M$ covering $M$. Because $M$ is connected, $O_1 \cap O_2$ is a nonempty open subset of $M$. Since $M$ has no isolated points and $K$ is countable (or directly, because $K$ meets each annulus $A_n$ in a single point while $M$ is connected), the complement $M \setminus K$ is dense in $M$. Hence there exists $y \in (O_1 \cap O_2) \setminus K$. For each $i \in \{1, 2\}$, either $y \in V_i$ or $y \in W_i \setminus K$, so $y \in U_1 \cap U_2$. Therefore $M_K$ is connected.

*Biconnectedness.* The identity map $\iota : M_K \to M$ is continuous and bijective. If $A, B \subseteq M_K$ are disjoint connected subsets each containing at least two points, then $\iota(A)$ and $\iota(B)$ are disjoint connected subsets of $M$, each containing at least two points, contradicting that [Miller's biconnected set is biconnected](../miller-biconnected-set/biconnected.md). Thus $M_K$ is biconnected. $\blacksquare$
