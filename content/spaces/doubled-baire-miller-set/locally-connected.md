---
value: false
status: lean
lean: TopologyByExample.DoubledBaireMillerSet.not_locallyConnectedSpace
lean_proof: TopologyByExample.DoubledBaireMillerSet.not_locallyConnectedSpace required_pos_ch
---
## Proof

Fix $q \in M \setminus \{p_0\}$ and separate $q$ from $p_0$ in the Hausdorff space $M$ by disjoint open sets $W_1 \ni q$ and $W_2 \ni p_0$. Any connected open neighbourhood $U \subseteq W_1$ of $q$ in $Y$ would project to a connected open subset of $M$ missing $W_2$, hence not dense in $M$; by wide connectedness of $M$ it would be the singleton $\{q\}$, impossible since $M$ is connected and nontrivial. $\blacksquare$
