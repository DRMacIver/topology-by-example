---
value: false
status: lean
lean: TopologyByExample.KModifiedHewittCorkscrew.not_regularSpace
---
The complement $X \setminus A = \emptyset \cup (X \setminus A)$ is $\tau_K$-open, so $A$ is $\tau_K$-closed, and $p_0 \notin A$ because $1/(n + 2) > 0$ for all $n \in \mathbb{N}$. We show that no $\tau_K$-closed neighbourhood of $p_0$ is disjoint from $A$.

Suppose for contradiction that $C$ is a $\tau_K$-closed neighbourhood of $p_0$ disjoint from $A$, and let $U \subseteq C$ be a $\tau_K$-open neighbourhood of $p_0$. Write $U = V_1 \cup (V_2 \setminus A)$ and $X \setminus C = W_1 \cup (W_2 \setminus A)$ with $V_1, V_2, W_1, W_2$ all $\tau_0$-open. Since $p_0 \in U \setminus A$, we have $p_0 \in V_1 \cup V_2$ and $(V_1 \cup V_2) \setminus A \subseteq U$. Since $A \subseteq X \setminus C$ and $A$ is disjoint from $W_2 \setminus A$, we have $A \subseteq W_1 \subseteq X \setminus C$.

Because $\varphi : N \to (X, \tau_0)$ is continuous and $\varphi(0, 2) = p_0 \in V_1 \cup V_2$, the Euclidean neighbourhood $\varphi^{-1}(V_1 \cup V_2)$ of $(0, 2)$ in the open upper half-plane contains $(1/(n + 2), 2)$ for some $n \in \mathbb{N}$. Then $\varphi(1/(n + 2), 2) \in (V_1 \cup V_2) \cap W_1$, so $\varphi^{-1}((V_1 \cup V_2) \cap W_1)$ is a Euclidean neighbourhood of $(1/(n + 2), 2)$ in $N$. Choose $\delta > 0$ such that $q = (1/(n + 2), 2 + \delta/2)$ lies in this preimage. Because the second coordinate of $q$ is $2 + \delta/2 \ne 2$, we have $\varphi(q) \notin A$, whence $\varphi(q) \in ((V_1 \cup V_2) \setminus A) \cap W_1 \subseteq U \cap (X \setminus C)$, contradicting $U \subseteq C$. Thus $(X, \tau_K)$ is not regular. $\blacksquare$
