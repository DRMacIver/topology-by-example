---
name: Regular open refinements with prescribed finite-stage trace
status: lean
lean: TopologyByExample.MisraAllPairs.exists_regularOpen_refinement
---
## Statement

For every open subset $O \subseteq X_\omega$ and every $n \in \mathbb{N}$, there is a regular open subset $V \subseteq O$ such that $j_n^{-1}(V) = j_n^{-1}(O)$.

## Proof

Write $O_k = j_k^{-1}(O)$ for each $k \in \mathbb{N}$. For any subset $U \subseteq X_k$, write $T(U) \subseteq X_{k+1}$ for its one-step apex-tail extension (keeping $U$ on $X_k$ and including $A(0)$ if $x \in U$ and $B(0)$ if $y \in U$ in the copy attached along $(x, y)$, as in the [canonical apex-tail extension](point-finite-extensions.md)).

*Construction of $V$.* Set $V_k = O_k$ for $k \le n$. Inductively for $k \ge n$, put
$$V_{k+1} = T(V_k) \cap O_{k+1}.$$
By induction, each $V_k$ is open in $X_k$ and $V_k \subseteq O_k$. Moreover, $i_k^{-1}(V_{k+1}) = V_k$ for all $k$: for $k < n$ this holds because $j_{k+1} \circ i_k = j_k$, and for $k \ge n$ because $i_k^{-1}(T(V_k)) = V_k \subseteq O_k = i_k^{-1}(O_{k+1})$. These compatible open sets therefore descend to an open subset $V \subseteq X_\omega$ with $j_k^{-1}(V) = V_k$ for every $k$; in particular, $V \subseteq O$ and $j_n^{-1}(V) = V_n = O_n = j_n^{-1}(O)$.

*$V$ is regular open.* Since $V$ is open, $V \subseteq \operatorname{int}(\overline{V})$. For the reverse inclusion, suppose for contradiction that some point $z \in \operatorname{int}(\overline{V}) \setminus V$ exists. Represent $z$ at a stage $k \ge n$, so $z = j_k(x)$ for some $x \in X_k$ (pushing a representative forward along the bonding maps if needed). Then $x \notin V_k$.

Since $j_{k+1}(i_k(x)) = z \in \operatorname{int}(\overline{V})$, the preimage $j_{k+1}^{-1}(\operatorname{int}(\overline{V}))$ is an open neighbourhood of $i_k(x)$ in $X_{k+1}$. In $X_{k+1}$, the copy of $E_0$ attached along $(x, x)$ has both apices identified with $i_k(x)$, so the preimage of $j_{k+1}^{-1}(\operatorname{int}(\overline{V}))$ in that copy is an open neighbourhood of $a$ and therefore contains a cell $c$ of that copy. Let $y \in X_{k+1}$ be the image of $c$. Then $y \in j_{k+1}^{-1}(\operatorname{int}(\overline{V}))$, and $W = \{y\}$ is open in $X_{k+1}$ (since $\{c\}$ is open in $E_0$ and contains neither apex). Because $x \notin V_k$, the copy attached along $(x, x)$ is disjoint from $T(V_k)$, so $W$ is disjoint from $T(V_k) \supseteq V_{k+1}$.

Let $\widetilde{W} \subseteq X_\omega$ be the canonical apex-tail extension of $W$ from stage $k + 1$ to $X_\omega$, with stage preimages $W_m = j_m^{-1}(\widetilde{W})$. Then $\widetilde{W}$ is open in $X_\omega$ and contains $j_{k+1}(y)$. Since one-step tail extension preserves disjointness and $V_{m+1} \subseteq T(V_m)$ for every $m \ge k + 1$, induction shows that $W_m$ and $V_m$ are disjoint for all $m \ge k + 1$, so $\widetilde{W} \cap V = \emptyset$. Thus $j_{k+1}(y) \notin \overline{V}$, contradicting $j_{k+1}(y) \in \operatorname{int}(\overline{V}) \subseteq \overline{V}$. Hence $\operatorname{int}(\overline{V}) = V$, so $V$ is regular open. $\blacksquare$
