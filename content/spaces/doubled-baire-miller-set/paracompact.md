---
value: true
status: lean
lean: TopologyByExample.DoubledBaireMillerSet.paracompactSpace
lean_proof: TopologyByExample.DoubledBaireMillerSet.paracompactSpace required_pos_ch
---
## Proof

Given an open cover $\mathcal{U}$ of $Y$, pick $U_1 \ni p_0$ and $U_2 \ni p_0'$ in $\mathcal{U}$ and an open neighbourhood $W_0$ of $p_0$ in $M$ with $W_0 \subseteq U_1$ and $W_0 \setminus \{p_0\} \subseteq U_2$. Refining the induced cover $\{W_0\} \cup \{(U \cap M) \setminus \{p_0\} : U \in \mathcal{U}\}$ of the metrizable (hence paracompact) space $M$ by a locally finite open cover $\mathcal{V}$, and lifting each $V \in \mathcal{V}$ to $V$ and (when $p_0 \in V$) also to $\{p_0'\} \cup (V \setminus \{p_0\})$, produces a locally finite open refinement of $\mathcal{U}$. $\blacksquare$
