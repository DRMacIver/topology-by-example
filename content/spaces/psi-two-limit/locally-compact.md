---
value: true
status: lean
lean: instance
---
## Proof

Every point of $\Psi_2$ has a neighbourhood base of compact open sets:

- *Isolated points.* Each singleton $\{a_{m, k}\}$, $\{b_{n, k}\}$, or $\{d_{m, n}\}$ is compact and open.
- *Column and row limits.* For any open neighbourhood $U$ of $p_m$, the set $A_m \cap U$ is an open neighbourhood of $p_m$ contained in $U$. Any open cover of $A_m \cap U$ has a member covering $p_m$, which leaves at most finitely many points of $A_m \cap U$ uncovered, so $A_m \cap U$ is compact. The same holds for $B_n \cap U$ at $q_n$.
- *Top limits.* For any open neighbourhood $U$ of $c$, there is $N \in \mathbb{N}$ with $U_N \subseteq U$, and $U_N$ is open. Given an open cover of $U_N$, pick a member $W$ containing $c$; then $U_M \subseteq W$ for some $M \ge N$, and $U_N \setminus W \subseteq \bigcup_{N \le m < M} A_m$. Each $A_m$ is compact as above, so the finite union $\bigcup_{N \le m < M} A_m$ is compact and admits a finite subcover. Hence $U_N$ is compact. Exchanging the roles of columns and rows gives the same for $V_N$ at $r$.

Thus $\Psi_2$ is locally compact. $\blacksquare$
