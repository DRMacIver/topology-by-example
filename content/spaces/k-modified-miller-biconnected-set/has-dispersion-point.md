---
value: false
status: lean
lean: TopologyByExample.S2MillerRefinements.KModifiedMiller.not_hasDispersionPoint
lean_proof: TopologyByExample.S2MillerRefinements.KModifiedMiller.not_hasDispersionPoint required_pos_ch
---
## Proof

Let $p \in M_K$. Because [Miller's biconnected set is biconnected](../miller-biconnected-set/biconnected.md) and [has no dispersion point](../miller-biconnected-set/has-dispersion-point.md), the punctured space $M \setminus \{p\}$ is connected in $M$. Since $M$ is a nontrivial connected $T_1$ space, $M$ is infinite, so $M \setminus \{p\}$ has at least two points.

We show that $M_K \setminus \{p\}$ is connected in $M_K$. Suppose $M_K \setminus \{p\} \subseteq U_1 \cup U_2$ with $U_1, U_2$ open in $M_K$ and meeting $M_K \setminus \{p\}$. Writing $U_i = V_i \cup (W_i \setminus K)$ with $V_i, W_i$ open in $M$ and setting $O_i = V_i \cup W_i$, the open sets $O_1, O_2$ of $M$ cover $M \setminus \{p\}$ and both meet $M \setminus \{p\}$. Because $M \setminus \{p\}$ is connected and open in $M$, the intersection $(M \setminus \{p\}) \cap O_1 \cap O_2$ is a nonempty open subset of $M$. As $M \setminus K$ is dense in $M$, there exists $y \in ((M \setminus \{p\}) \cap O_1 \cap O_2) \setminus K$, and then $y \in (M_K \setminus \{p\}) \cap U_1 \cap U_2$. Thus $M_K \setminus \{p\}$ is a connected subset of $M_K$ with at least two points, so $p$ is not a dispersion point of $M_K$. $\blacksquare$
