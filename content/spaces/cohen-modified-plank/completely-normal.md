---
value: true
status: lean
lean: instance
---
Let $A, B \subseteq X$ be separated subsets (that is, $A \cap \overline{B} = \emptyset$ and $\overline{A} \cap B = \emptyset$). For each $a \in A$, choose a basic open neighbourhood $U_a$ of $a$ disjoint from $\overline{B}$; for each $b \in B$, choose a basic open neighbourhood $V_b$ of $b$ disjoint from $\overline{A}$.

We show that if two basic neighbourhoods $U_a$ and $V_b$ intersect, then either $a \in V_b$ or $b \in U_a$. If $U_a = \{a\}$, then any point of $U_a \cap V_b$ is $a$, so $a \in V_b$; similarly, if $V_b = \{b\}$, then $b \in U_a$. Otherwise, both $a = (\alpha_a, \omega_1)$ and $b = (\alpha_b, \omega_1)$ lie on the top edge $E$, so $U_a = L_a \times (\gamma_a, \omega_1]$ and $V_b = L_b \times (\gamma_b, \omega_1]$, where $L_a$ is $\{0\}$ or $(\beta_a, \alpha_a]$ and $L_b$ is $\{0\}$ or $(\beta_b, \alpha_b]$. Take $(\xi, \eta) \in U_a \cap V_b$. Then $\xi \in L_a \cap L_b$, so $\xi \le \alpha_a$ and $\xi \le \alpha_b$. If $\alpha_a \le \alpha_b$, then $\xi \le \alpha_a \le \alpha_b$, and because $L_b$ is order-convex and contains both $\xi$ and $\alpha_b$, we have $\alpha_a \in L_b$; since $\omega_1 \in (\gamma_b, \omega_1]$, it follows that $a \in V_b$. Exchanging the roles of $a$ and $b$ when $\alpha_b \le \alpha_a$ gives $b \in U_a$.

Because $U_a \cap \overline{B} = \emptyset$ and $V_b \cap \overline{A} = \emptyset$, neither $a \in V_b$ nor $b \in U_a$ can hold. Hence $U_a \cap V_b = \emptyset$ for all $a \in A$ and $b \in B$, so $\bigcup_{a \in A} U_a$ and $\bigcup_{b \in B} V_b$ are disjoint open sets containing $A$ and $B$, respectively. $\blacksquare$
