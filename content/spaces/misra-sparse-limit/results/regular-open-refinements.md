---
name: Regular-open neighbourhood refinements
status: lean
lean: TopologyByExample.MisraSparse.EnumeratedLimit.regularOpen_neighbourhood
---
## Statement

If $O \subseteq X_\omega$ is open and $z \in O$, then there is a regular open set $V \subseteq X_\omega$ with $z \in V \subseteq O$.

## Proof

Write $O_k = j_k^{-1}(O)$ for each $k \in \mathbb{N}$, and write $T$ for the one-step tail extension from [closed finite-stage embeddings](closed-stages.md). Let $n \in \mathbb{N}$ be the least stage with $z \in j_n(X_n)$, and choose $x \in X_n$ with $j_n(x) = z$.

*Starting regular open neighbourhood.* Choose a regular open neighbourhood $U \subseteq O_n$ of $x$ in $X_n$ as follows. If $n = 0$, such a $U$ exists because [$X_0 = E_0$ is semiregular](../../misra-e0/semiregular.md). If $n > 0$, then $x$ is the image of a non-apex point $p$ in a newly attached copy of $E_0$. Pulling $O_n$ back to that copy gives an open neighbourhood of $p$ in $E_0$, which contains a clopen neighbourhood $C \subseteq E_0$ of $p$ avoiding both apices (either $\{p\}$ if $p$ is a cell, or the intersection of $R_\alpha$ with the pullback if $p = c_\alpha$). The image $U$ of $C$ in $X_n$ is clopen (hence regular open) in $X_n$ and satisfies $x \in U \subseteq O_n$.

*Construction of $V$.* Put $V_n = U$. For $k \ge n$, inductively set $V_{k+1} = T(V_k) \cap O_{k+1}$; for $k < n$, let $V_k$ be the preimage of $U$ under the composite bonding map $X_k \to X_n$. By induction, each $V_k$ is open in $X_k$, $V_k \subseteq O_k$, and $i_k^{-1}(V_{k+1}) = V_k$ for all $k \in \mathbb{N}$ (using $i_k^{-1}(T(V_k)) = V_k \subseteq O_k = i_k^{-1}(O_{k+1})$ for $k \ge n$). These compatible open sets descend to an open set $V \subseteq O$ with $j_k^{-1}(V) = V_k$ for all $k$; in particular $j_n^{-1}(V) = U$, so $z = j_n(x) \in V$.

*$V$ is regular open.* Since $V$ is open, $V \subseteq \operatorname{int}(\overline{V})$. Suppose for contradiction that some point $w \in \operatorname{int}(\overline{V}) \setminus V$ exists. There are two cases.

*Case 1: $w \in j_n(X_n)$.* Write $w = j_n(y)$ with $y \in X_n \setminus U$. For every point $q \in X_n \setminus \overline{U}$, choose an open neighbourhood $G \subseteq X_n$ of $q$ disjoint from $U$. Because one-step tail extension preserves disjointness and $V_{k+1} \subseteq T(V_k)$ for all $k \ge n$, the [tail extension](closed-stages.md) $\widetilde{G} \subseteq X_\omega$ is an open neighbourhood of $j_n(q)$ disjoint from $V$, so $j_n(q) \notin \overline{V}$. Hence $j_n^{-1}(\operatorname{int}(\overline{V}))$ is an open subset of $X_n$ contained in $\overline{U}$, and therefore contained in $\operatorname{int}(\overline{U}) = U$ since $U$ is regular open. This contradicts $y \in j_n^{-1}(\operatorname{int}(\overline{V})) \setminus U$.

*Case 2: $w \notin j_n(X_n)$.* Let $k > n$ be the least stage with $w \in j_k(X_k)$, and write $w = j_k(y)$ with $y \in X_k \setminus V_k$. Then $y$ is the image of a non-apex point in a designated copy of $X_k$. Every non-apex point in a designated copy belongs to a strand and is therefore the first attachment endpoint of a successor copy of $E_0$ in $X_{k+1}$. Pulling $j_{k+1}^{-1}(\operatorname{int}(\overline{V}))$ back to that copy gives an open neighbourhood of the apex $a$ in $E_0$, which contains an $a$-sheet cell $c$. Let $p \in X_{k+1}$ be the image of $c$; then $p \in j_{k+1}^{-1}(\operatorname{int}(\overline{V}))$, and $W = \{p\}$ is open in $X_{k+1}$. Because $y \notin V_k$, the set $T(V_k)$ omits $A(0)$ in that copy (even if the copy's second endpoint lies in $V_k$, $T(V_k)$ includes only $B(0)$ on the opposite sheet), so $W$ is disjoint from $T(V_k) \supseteq V_{k+1}$. The tail extension $\widetilde{W} \subseteq X_\omega$ is therefore an open neighbourhood of $j_{k+1}(p)$ disjoint from $V$, contradicting $j_{k+1}(p) \in \operatorname{int}(\overline{V}) \subseteq \overline{V}$.

Thus $\operatorname{int}(\overline{V}) = V$, so $V$ is regular open. $\blacksquare$
