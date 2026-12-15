---
value: true
status: lean
lean: instance
---
Each finite face $\Delta^n$ is the continuous image of the compact standard Euclidean $n$-simplex, hence compact. We show that every compact subset $A \subseteq \Delta^\infty$ is contained in some $\Delta^n$.

Suppose for contradiction that $A \not\subseteq \Delta^n$ for every $n$. Inductively choose $s_0 \in A \setminus \Delta^0$ and, given $s_k$, choose $s_{k+1} \in A \setminus \Delta^{M_k}$ where $M_k = \max \operatorname{supp}(s_k)$. Then $M_0 < M_1 < \dots$, so $S = \{s_k : k \in \mathbb{N}\}$ meets each $\Delta^n$ in finitely many points. Let $Z = \{z_m : m \in \mathbb{N}\}$. Every subset of $S \cup Z$ meets each $\Delta^n$ finitely, hence has weakly open complement; moreover any open condition at $z_{n+1}$ is satisfied because $(S \cup Z) \cap \Delta^n$ is finite. Therefore $U_0 = \Delta^\infty \setminus (S \cup Z)$, $V_k = \Delta^\infty \setminus ((S \setminus \{s_k\}) \cup (Z \setminus \{s_k\}))$ ($k \in \mathbb{N}$) and $W_m = \Delta^\infty \setminus (S \cup (Z \setminus \{z_m\}))$ ($m \in \mathbb{N}$) form an open cover of $\Delta^\infty$. Since $s_k \in A$ belongs only to $V_k$, no finite subfamily covers $A$, contradicting compactness. $\blacksquare$
