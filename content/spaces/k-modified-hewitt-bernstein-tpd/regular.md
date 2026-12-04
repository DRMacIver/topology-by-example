---
value: false
status: lean
lean: TopologyByExample.KModifiedHewittBernsteinTPD.not_regularSpace
---
The complement $X \setminus A = \emptyset \cup (X \setminus A)$ is $\tau_K$-open, so $A$ is $\tau_K$-closed, and $p_0 \notin A$ because $d_\infty(b_n, b_0) > 1/(n + 3) > 0$ for every $n \in \mathbb{N}$. We show that no $\tau_K$-closed neighbourhood of $p_0$ is disjoint from $A$.

Suppose for contradiction that $C$ is a $\tau_K$-closed neighbourhood of $p_0$ disjoint from $A$, and let $U \subseteq C$ be a $\tau_K$-open neighbourhood of $p_0$. Write $U = V_1 \cup (V_2 \setminus A)$ and $X \setminus C = W_1 \cup (W_2 \setminus A)$ with $V_1, V_2, W_1, W_2$ all $\tau_0$-open. Since $p_0 \in U \setminus A$, we have $p_0 \in V_1 \cup V_2$ and $(V_1 \cup V_2) \setminus A \subseteq U$. Since $A \subseteq X \setminus C$ and $A$ is disjoint from $W_2 \setminus A$, we have $A \subseteq W_1 \subseteq X \setminus C$.

Because $\varphi : L \to (X, \tau_0)$ is continuous and $b_n \to b_0$ in $L$, the open neighbourhood $\varphi^{-1}(V_1 \cup V_2)$ of $b_0$ contains $b_N$ for some $N \in \mathbb{N}$. Then $\varphi(b_N) \in (V_1 \cup V_2) \cap W_1$, so $\varphi^{-1}((V_1 \cup V_2) \cap W_1)$ contains $b_N$ as an open neighbourhood in the open upper half-plane of $L$. Choose an open set $G \subseteq \mathbb{R} \times (0, \infty)$ containing $b_N$ whose trace on $L$ lies in $\varphi^{-1}((V_1 \cup V_2) \cap W_1)$. The open set $(G \cap A_N) \setminus \{b_N\}$ is nonempty and meets $B$ at some point $q \in B$ by density of $B$. Because the annuli $A_m$ are pairwise disjoint, $q \notin \{b_m : m \in \mathbb{N}\}$, so $\varphi(q) \notin A$. Hence $\varphi(q) \in ((V_1 \cup V_2) \setminus A) \cap W_1 \subseteq U \cap (X \setminus C)$, contradicting $U \subseteq C$. Thus $(X, \tau_K)$ is not regular. $\blacksquare$
